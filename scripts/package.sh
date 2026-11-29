#!/usr/bin/env bash
# 打包成 Claude Desktop / claude.ai 可上传的 zip：dist/<skill>.zip（zip 里是 <skill>/SKILL.md 这一层）。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/dist"
for skill in mindful-awareness deep-thinking; do
  rm -f "$ROOT/dist/$skill.zip"
  (cd "$ROOT/skills" && zip -qr "$ROOT/dist/$skill.zip" "$skill" -x '*.DS_Store')
  echo "$ROOT/dist/$skill.zip"
done
