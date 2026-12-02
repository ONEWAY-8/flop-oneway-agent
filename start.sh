#!/bin/bash
set -e
cd "$(dirname "$0")"

if ! command -v node >/dev/null 2>&1; then
  echo "❌ Node.js가 없습니다. https://nodejs.org 에서 설치해 주세요."
  exit 1
fi
if ! command -v python3 >/dev/null 2>&1; then
  echo "❌ Python3가 없습니다."
  exit 1
fi

if [ ! -d "node_modules" ]; then
  echo "[+] 패키지 자동 설치 중..."
  npm install --silent
fi

if ! python3 -c "import cryptography" 2>/dev/null; then
  echo "[+] Python cryptography 설치 중..."
  pip3 install cryptography --quiet
fi

if [ ! -f "config.json" ] || [ ! -f "wallet.pem" ]; then
  ./setup.sh
fi

exec ./run.sh
