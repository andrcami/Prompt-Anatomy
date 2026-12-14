#!/usr/bin/env bash
# Runs the live evals (real, billed model runs) for the plugin.
# The test cases live in evals/prompt-anatomy/, outside the plugin folder, so the Anthropic Directory's
# text checks never see their run settings. This script copies the plugin and the cases into a temporary
# folder and runs `claude plugin eval` there. Extra arguments go to `claude plugin eval`.
# Usage: ./scripts/eval.sh [--json out.json] [--case <name>] [-j 4] ...
set -euo pipefail
cd "$(dirname "$0")/.."
CLAUDE_BIN="${CLAUDE_BIN:-claude}"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
cp -R plugins/prompt-anatomy "$TMP/prompt-anatomy"
cp -R evals/prompt-anatomy "$TMP/prompt-anatomy/evals"
"$CLAUDE_BIN" plugin eval "$TMP/prompt-anatomy" --trust-plugin "$@"
