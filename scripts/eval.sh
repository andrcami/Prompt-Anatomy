#!/usr/bin/env bash
# Runs the live evals (real, billed model runs) for the plugin.
# The test cases live in evals/prompt-anatomy/, outside the plugin folder, so the Anthropic Directory's
# text checks never see their run settings. This script copies the plugin and the cases into a temporary
# folder and runs `claude plugin eval` there. Extra arguments go to `claude plugin eval`.
# The temporary folder is deleted at exit, so the results (aggregate-result.json) and the HTML report are
# written to evals/prompt-anatomy/results/<timestamp>/ instead, unless you pass --output-dir or --report.
# Usage: ./scripts/eval.sh [--json out.json] [--case <name>] [-j 4] ...
set -euo pipefail
cd "$(dirname "$0")/.."
CLAUDE_BIN="${CLAUDE_BIN:-claude}"
RESULTS="$PWD/evals/prompt-anatomy/results/$(date -u +%Y-%m-%dT%H-%M-%SZ)"
EXTRA=()
has_arg() { local a; for a in "${@:2}"; do [[ $a == "$1" || $a == "$1="* ]] && return 0; done; return 1; }
has_arg --output-dir "$@" || EXTRA+=(--output-dir "$RESULTS")
has_arg --report "$@" || EXTRA+=(--report "$RESULTS/report.html")
[[ ${#EXTRA[@]} -gt 0 ]] && mkdir -p "$RESULTS"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
cp -R plugins/prompt-anatomy "$TMP/prompt-anatomy"
cp -R evals/prompt-anatomy "$TMP/prompt-anatomy/evals"
# ${EXTRA[@]+...} keeps an empty array safe under set -u in bash 3.2 (macOS).
"$CLAUDE_BIN" plugin eval "$TMP/prompt-anatomy" --trust-plugin ${EXTRA[@]+"${EXTRA[@]}"} "$@"
