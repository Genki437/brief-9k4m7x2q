#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
MSG="${1:-Update dashboard}"
git add -A
if git diff --cached --quiet; then
  echo "変更はありません（すでに最新が公開URLに反映されています）"
else
  git commit -m "$MSG"
  git push origin main
  echo "公開URLへ反映しました: https://genki437.github.io/brief-9k4m7x2q/"
fi
