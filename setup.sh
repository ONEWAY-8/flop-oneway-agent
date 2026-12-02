#!/bin/bash
set -e
cd "$(dirname "$0")"

echo "=================================================="
echo " 🛠️ FLOP 에이전트 1분 초기 설정"
echo "=================================================="

if [ ! -d "node_modules" ]; then
  echo "[+] 필수 Node.js 패키지 설치 중..."
  npm install --silent
fi

if ! python3 -c "import cryptography" 2>/dev/null; then
  echo "[+] 필수 Python 패키지 설치 중..."
  pip3 install cryptography --quiet
fi

echo ""
echo "🌐 프록시 주소가 있으면 입력하세요 (없으면 그냥 엔터 -> 내 인터넷 직접 연결)"
read -p "프록시 URL (예: http://user:pass@ip:port 또는 엔터): " PROXY_URL

if [ -n "$PROXY_URL" ]; then
  echo "{\"proxy\": \"$PROXY_URL\"}" > config.json
  echo "✅ 프록시 설정 완료 (config.json)"
else
  echo "{}" > config.json
  echo "✅ 직접 연결 설정 완료 (config.json)"
fi
chmod 600 config.json

if [ ! -f "wallet.pem" ]; then
  echo "[+] 새 독립 Ed25519 지갑을 생성합니다..."
  node -e '
    const fs = require("fs");
    const crypto = require("crypto");
    const { Keyring } = require("@polkadot/keyring");
    const { cryptoWaitReady } = require("@polkadot/util-crypto");
    (async () => {
      await cryptoWaitReady();
      const seed = crypto.randomBytes(32);
      const pair = new Keyring({ type: "ed25519", ss58Format: 42 }).addFromSeed(seed);
      const out = {
        ss58_address: pair.address,
        privateKey: { d: seed.toString("base64url") }
      };
      fs.writeFileSync("wallet.pem", JSON.stringify(out, null, 2), { mode: 0o600 });
      console.log("✅ 새 지갑 생성 완료:", pair.address);
    })();
  '
else
  echo "✅ 기존 wallet.pem 확인됨"
fi

echo ""
echo "🎉 준비 완료! 이제 ./start.sh (또는 맥에서 FLOP_Start.command 더블클릭)로 바로 실행됩니다."
