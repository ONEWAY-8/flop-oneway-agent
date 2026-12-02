# FLOP 테스트넷 원클릭 자동 에이전트 (`flop-oneway-agent`)

복잡한 설정 없이 **딱 한 줄(또는 Mac 더블클릭)**로 **테스트넷 FLOP 수령 → AI 추론 전송 → 바우처(Voucher) 적립**까지 자동으로 실행하는 초보자용 오픈소스 도구입니다.

> **보안 안내**: 내 지갑 파일(`wallet.pem`)과 프록시 설정(`config.json`)은 `.gitignore`로 차단되어 외부에 절대 올라가지 않으며, 본인 컴퓨터에만 안전하게 저장됩니다.

---

## 방법 1. 터미널 한 줄 "딸깍" 설치 & 실행 (가장 쉬움)

터미널을 열고 아래 한 줄만 복사해서 붙여넣고 엔터를 치세요:

```bash
curl -sL https://raw.githubusercontent.com/ONEWAY-8/flop-oneway-agent/main/install.sh | bash
```

1. 프록시가 있으면 입력하고, **없으면 그냥 엔터**를 누르세요.
2. 새 지갑(`wallet.pem`)이 자동으로 만들어지고 바로 수령·추론이 시작됩니다.

---

## 방법 2. Mac에서 더블클릭("딸깍")으로 실행하기

1. 저장소를 다운로드한 뒤 폴더 안의 **`FLOP_Start.command`** 파일을 더블클릭하세요.
2. 패키지 설치 → 지갑 생성 → 파우셋 수령 → GPU 추론 적립까지 한 번에 자동 실행됩니다.

---

## 방법 3. AI 에이전트(ChatGPT / 클로드 등)에게 시키기

아래 문구를 그대로 복사해서 본인이 쓰는 AI에게 붙여넣으세요:

```text
https://github.com/oneway-8/flop-oneway-agent 저장소를 내 컴퓨터에 설치하고 ./start.sh 로 실행해 줘.
내 지갑 파일(wallet.pem)과 설정(config.json)은 절대 외부에 공유하지 말고 내 컴퓨터에만 보관해 줘.
```

---

## 포함 기능
- **원클릭 자동 실행 (`start.sh` / `install.sh` / `FLOP_Start.command`)**: 필수 패키지 설치부터 지갑 생성·실행까지 자동화
- **단일 프록시 완전 격리 (`proxy_setup.mjs`)**: 프록시 입력 시 모든 HTTP/HTTPS/RPC/WebSocket 통신이 해당 프록시만 타도록 강제
- **SDK 타임아웃 자동 패치 (`patch_sdk.mjs`)**: `npm install` 시 `@flop-labs/sdk`의 `optimisticOpen` 패치 자동 적용
- **활성 마이너 자동 전환 (`infer.mjs`)**: 응답 가능한 마이너(`ada-02`, `no202`, `q4b-01`, `div-02`)를 순회하며 `0.8 FLOP` 단위로 추론 및 온체인 바우처(`assets.account`) 적립 확인
