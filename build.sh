#!/bin/bash
# Package the skill folder as the zip claude.ai expects (folder at the zip root).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p dist
rm -f dist/social-research.zip
zip -qr dist/social-research.zip social-research -x '*.DS_Store'
echo "built dist/social-research.zip"
