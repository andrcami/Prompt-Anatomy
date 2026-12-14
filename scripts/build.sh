#!/usr/bin/env bash
# Builds installable bundles into dist/:
#   prompt-anatomy.zip  - upload to Claude.ai (Settings > Capabilities > Skills) or unzip into ~/.claude/skills
#   portable/           - copy-paste versions for ChatGPT, Grok, Gemini and other assistants
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist
(cd plugins/prompt-anatomy/skills && zip -qr ../../../dist/prompt-anatomy.zip prompt-anatomy)
# Codex metadata (agents/openai.yaml) ships in the zip only. It's kept out of the plugin folder for the Directory's checks.
STAGE="$(mktemp -d)"; mkdir -p "$STAGE/prompt-anatomy" && cp -R extras/codex/agents "$STAGE/prompt-anatomy/"
(cd "$STAGE" && zip -qr "$OLDPWD/dist/prompt-anatomy.zip" prompt-anatomy/agents); rm -rf "$STAGE"
cp -R portable dist/portable
echo "Built:"; ls -la dist dist/portable
