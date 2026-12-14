"""Scans the plugin folder for text that the Anthropic Directory's policy check refuses for accounts
that aren't Verified (as of Dec 2026): install, download or shell commands, package-manager names,
$VARIABLES, settings or credentials file names, Claude Code options, hook names, agent files,
steps that start another AI agent (including handing work to another model or session), coding-agent
product names, web addresses, the word "link", and code blocks. The Directory matches words, so this does too.
The link fields `homepage` and `repository` in plugin.json are allowed.
Usage: directory_text_check.py <plugin-folder>   (exit 1 if anything matches)"""
import pathlib, re, sys
sys.stdout.reconfigure(encoding="utf-8")  # findings quote file text, which can hold characters the Windows console default (cp1252) cannot print

PATTERNS = {
    "web address": r"https?://|www\.|\b[a-z0-9-]+\.(?:com|ai|org|io|net|dev)\b",
    # v1.1.5 and v1.1.6 were refused for platforms.md (download, web address, or link), and the only
    # "download"-like words left were "upload(s)", all in that file, so match upload too.
    "download/install step": r"\b(?:down|up)load|\binstall",
    "shell or package manager": r"\b(?:npm|npx|pip|pipx|uvx|curl|wget|brew|apt-get|bash|sudo)\b",
    "variable": r"\$[A-Za-z_{]",
    # no leading \b on tokens: the Directory also matches it inside names such as max_completion_tokens
    "settings/credentials": r"\bsettings?\b|credential|api[ _-]?key|tokens?\b|\.mcp\.json|\.env\b",
    "Claude Code option or file": r"--[a-z][a-z-]+|allowedTools|CLAUDE\.md|\.claude/",
    "hook": r"\bhooks?\b|SessionStart|PreToolUse|PostToolUse|UserPromptSubmit",
    "agent": r"\bagents?\b|subagent|agentic",
    # handing work to another model or session reads as starting another AI agent (v1.1.3 refusal)
    "agent-like step": r"\bdelegat|\bspawn|\brun (?:it |the prompt |a task )?on \[|another (?:session|instance)|a task on a chosen",
    "agent or router product": r"\bclaude code\b|\bcodex\b|\bopenrouter\b",
    "code-like text": r"&#\d+;|window\.[a-z]|\$\{",
    # v1.1.4 follow-up refusal (14 Dec 2026): a plugin with code blocks or the word "link" counts as
    # "a plugin with commands", and then no text change is accepted automatically
    "code block": r"^\s*(?:```|~~~)",
    # v1.1.5 refusal (14 Dec 2026): "linked" in platforms.md, so match every word that starts with "link".
    # The product name LinkedIn was in the same release and was not flagged.
    "link word": r"\blink(?!edin)\w*",
}
root = pathlib.Path(sys.argv[1])
hits = []
for f in sorted(root.rglob("*")):
    if not f.is_file() or f.suffix.lower() in {".png", ".jpg", ".jpeg", ".gif"}:
        continue
    rel = f.relative_to(root)
    for part in rel.parts[:-1]:
        if re.fullmatch(r"agents?|hooks?|commands?|\.claude", part, re.I):
            hits.append(f"{rel}: [folder name] '{part}' (reads as an agent, hook or command folder)")
    for n, line in enumerate(f.read_text(encoding="utf-8", errors="replace").splitlines(), 1):
        if rel.as_posix() == ".claude-plugin/plugin.json" and re.search(r'"(homepage|repository)"', line):
            continue
        for kind, pat in PATTERNS.items():
            for m in re.finditer(pat, line, re.I):
                hits.append(f"{rel}:{n}: [{kind}] '{m.group(0)}'  …{line.strip()[:120]}")
print("\n".join(hits) if hits else "No Directory-policy words found.")
sys.exit(1 if hits else 0)
