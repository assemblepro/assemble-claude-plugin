#!/usr/bin/env bash
# Builds the ChatGPT / Agent Plugins submission ZIP: root plugin.json + mcp.json, assets and skills only.
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(python3 -c 'import json;print(json.load(open("plugin.json"))["version"])')
out="dist/assemble-pro-chatgpt-${version}.zip"
mkdir -p dist && rm -f "$out"
zip -qr "$out" plugin.json mcp.json LICENSE README.md assets skills
echo "$out"
