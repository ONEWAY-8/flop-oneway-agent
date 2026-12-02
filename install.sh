#!/bin/bash
set -e
echo "=================================================="
echo " 🚀 FLOP Oneway Agent 원클릭 설치 및 실행"
echo "=================================================="

TARGET_DIR="$HOME/flop-oneway-agent"
if [ ! -d "$TARGET_DIR" ]; then
  git clone https://github.com/ONEWAY-8/flop-oneway-agent.git "$TARGET_DIR"
else
  cd "$TARGET_DIR" && git pull --ff-only || true
fi

cd "$TARGET_DIR"
chmod +x setup.sh start.sh run.sh FLOP_Start.command claim.py infer.mjs
./start.sh
