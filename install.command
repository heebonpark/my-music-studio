#!/bin/bash
# 나만의 음악 만들기 — 맥미니 설치/업데이트 스크립트
DEST="$HOME/나만의음악만들기"
REPO="https://github.com/heebonpark/my-music-studio.git"
if [ -d "$DEST/.git" ]; then
  echo "업데이트 중..."; git -C "$DEST" pull --ff-only
else
  echo "설치 중..."; git clone "$REPO" "$DEST"
fi
open "$DEST/index.html"
echo "완료: $DEST"
