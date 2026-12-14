# Validation report: Prompt Anatomy v1.1.4

**Result: ✅ PASSED** · commit `15e552f` · 2026-12-14 18:05 UTC
Run by: GitHub Actions, run 49355618213 · Tools: 2.1.327 (Claude Code) · skillevaluator, version 1.0.1

| Check | Result |
|---|---|
| Marketplace manifest (`claude plugin validate . --strict`) | ✅ pass |
| Plugin manifest (`claude plugin validate plugins/prompt-anatomy --strict`) | ✅ pass |
| Anthropic Directory rules (`claude plugin validate plugins/prompt-anatomy --profile directory`) | ✅ pass |
| Directory text policy: no commands, settings, agent or web-address words in the plugin folder (`scripts/directory_text_check.py`) | ✅ pass |
| Build (`./scripts/build.sh`) | ✅ pass |
| NVIDIA SkillEvaluator Tier 1: quality **98.8/100 (A)**, 0 critical, 0 high, 0 medium, 2 low | ✅ pass |
| Live evals (`claude plugin eval`): **20/21 runs** pass with the skill; every case passes in at least 2 of 3 runs: yes; mean lift over no skill +0.18 | ✅ pass |

## Live evals

Run 2026-12-14T17:18:32.125Z on 2.1.346, 3 runs per case with and without the skill.

| Case | With skill | Without | Runs passed (with) |
|---|---|---|---|
| boat-purchase-fires | 1.00 | 1.00 | 3/3 |
| grok-sentiment-defaults | 1.00 | 0.83 | 3/3 |
| improve-chatgpt-prompt | 0.92 | 0.75 | 2/3 |
| linkedin-prompt-delivery | 1.00 | 0.25 | 3/3 |
| specific-email-no-questions | 1.00 | 1.00 | 3/3 |
| vague-car-prices-malta | 1.00 | 0.80 | 3/3 |
| vat-rate-no-fire | 1.00 | 1.00 | 3/3 |

## SkillEvaluator validators

| Validator | Status |
|---|---|
| Schema & Repository Governance | passed |
| Semantic Version Validation | passed |
| Security Scan | passed |
| PII Scan | passed |
| License Compliance | passed |
| Code Risk Analysis | passed |
| Secrets Detection | passed |
| Code Integrity & Hygiene | passed |
| Dependency Vulnerability Audit | passed |
| Unicode Smuggling Detection | passed |
| QUALITY | passed |
| SCRIPT_LINT | passed |
| Harness Compatibility | passed |

The full findings are in [`skillevaluator/skillevaluator-tier1.md`](skillevaluator/skillevaluator-tier1.md). Command logs are in [`logs/`](logs/).
