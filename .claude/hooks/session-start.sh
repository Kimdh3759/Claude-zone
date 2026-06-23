#!/bin/bash
set -euo pipefail

# 원격 환경에서만 실행
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

INSTALL_DIR="${HOME}/.im-not-ai"

# 이미 설치되어 있으면 업데이트만
if [ -d "$INSTALL_DIR/.git" ]; then
  echo "[humanize-korean] 저장소 업데이트 중..."
  git -C "$INSTALL_DIR" pull --ff-only --quiet 2>/dev/null || true
else
  echo "[humanize-korean] 저장소 클론 중..."
  git clone --depth 1 https://github.com/epoko77-ai/im-not-ai.git "$INSTALL_DIR" --quiet
fi

# 스킬 및 에이전트 설치
echo "[humanize-korean] 스킬 설치 중..."
bash "$INSTALL_DIR/install.sh" --claude-only

echo "[humanize-korean] 설치 완료."
