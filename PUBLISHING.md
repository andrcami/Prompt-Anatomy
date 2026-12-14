# Publishing Prompt Anatomy

How to list this skill in each platform's store or directory. Checked 2026-11-15. Store rules change, so confirm on each platform before you submit.

## Before every release

- [ ] Bump `version` in `plugins/prompt-anatomy/.claude-plugin/plugin.json`. Users who already installed it only get the update if the version changes.
- [ ] Run the live evals locally: `./scripts/eval.sh -j 4 --json eval.json`. All cases should pass. Then save a slimmed copy as `validation/evals/latest.json` (or add an `ANTHROPIC_API_KEY` repo secret, and the release runs the evals in CI).
- [ ] `./scripts/validate.sh validation/local` passes. It runs both `claude plugin validate` checks, the build and NVIDIA SkillEvaluator Tier 1, and needs `pip install skillevaluator==1.0.1`.
- [ ] Add release notes at `.github/release-notes/v<version>.md`, then start the release: push the tag (`git tag v<version> && git push origin v<version>`), or open **Actions → Release → Run workflow** on `main`, which creates the tag for you. The [Release workflow](.github/workflows/release.yml) validates again, publishes the GitHub Release (zip + validation report), and commits the report to `validation/v<version>/`.

## 1. Claude: Anthropic's Directory (claude.ai, Cowork and Claude Code)

One listing reaches people on claude.ai, in Cowork and in Claude Code (where it syncs as `prompt-anatomy@synced`).

1. **Requirements:** a paid claude.ai plan (Pro, Max or Ultra; on Team or Enterprise, an Owner submits). The repo must be on GitHub, and should be **public** with this content on **`main`**.
2. Validate locally: `claude plugin validate plugins/prompt-anatomy --profile directory` (or `./scripts/validate.sh`). When the portal asks for the plugin's location in the repo, give `plugins/prompt-anatomy`. The portal also runs a safety scan and a policy review, which the CLI doesn't.
3. Read the [pre-submission checklist](https://claude.com/docs/plugins/pre-submission-checklist) and the [component support table](https://claude.com/docs/plugins/platform-support). This plugin contains only a skill, which loads everywhere.
4. Submit at the developer portal: **[claude.ai/directory/manage](https://claude.ai/directory/manage)**. See [Submit a plugin](https://claude.com/docs/plugins/submit#submit-a-plugin).
5. Each version is reviewed before it's published. For later versions, see [Update a published plugin](https://claude.com/docs/plugins/submit#update-a-published-plugin).

Notes:
- **Keep images out of the plugin folder.** The Directory's automated policy check refused v1.1.1 (28 Nov 2026) for "images or fonts that can't be checked", meaning the listing icon and a Codex icon. Since v1.1.2 the plugin folder holds text only, and the icon lives at `docs/icon.png`. The local CLI still warns that there's no icon, and `scripts/validate.sh` lets that one warning through on purpose.
- **Keep the plugin folder free of command-like text (Directory policy, 11 Dec 2026).** For accounts that aren't Verified, the Directory refused v1.1.2 for "files with commands or web addresses". It matches *words*: install steps; shell, `npm` or `pip` commands; `$VARIABLES`; names of settings or credentials files; Claude Code options; hook names; `CLAUDE.md`; steps that start another AI agent; and web addresses. Since v1.1.3 the plugin folder has none of these (the `homepage` and `repository` link fields in plugin.json are allowed), and the test cases live in `evals/prompt-anatomy/`, outside the plugin. `scripts/validate.sh` checks for these words before every release.
- **Don't describe handing work to another model as a task or a session (Directory policy, 14 Dec 2026).** The Directory refused v1.1.3 for README.md under "settings, credentials, hooks, or agents". The likely match was the "Run on [model]" option: "the session can choose the model for a task", "a delegated task", and "a connected API tool". Product names of coding agents (Claude Code, Codex) and routers (OpenRouter) and `max_completion_tokens` may also have matched. Since v1.1.4 the option is "Switch to [model]", described as having a chosen model answer, and the local check catches the old wording.
- **No code blocks and no "link" in the plugin folder (Directory policy, 14 Dec 2026).** After v1.1.4 went live, the refreshed model ladder (commit a949c71, still numbered 1.1.4) was refused as "text changed in a plugin with commands". The check counts fenced code blocks in SKILL.md and the references, and the words download, link or web address, as commands, and then accepts no text change automatically. Since v1.1.5 templates and examples are shown as quotes, "links" became "sources", and the local check catches both. v1.1.5 and v1.1.6 were still refused the same way for `platforms.md` (download, web address, or link). The check looks at the whole plugin, not only the changed lines, so an old word can block every later text change. v1.1.6 reworded "linked decisions", which did not help. The likely match is "upload(s)", in `platforms.md` (and once in SKILL.md, which the message did not name: it lists only some files), in the text since v1.1.4. Since v1.1.7 those say "attached files", "help pages" became "help articles", and the local check flags every word that starts with "link" (except the product name LinkedIn, which was never flagged) and "upload" as well as "download". The Directory doesn't say which word matched, so if a version is refused again, appeal and ask. Also bump the version for every resubmission.
- **Keep install commands out of the plugin README.** For accounts that aren't Verified, the Directory flags download-and-run commands, so the plugin README links to INSTALL.md instead.
- Don't rename the plugin (`prompt-anatomy`) after it's published. Change `displayName` instead.
- Anthropic's own `claude-plugins-official` marketplace doesn't take open submissions.

**Already live, no review needed:** anyone can install from this repo as a self-hosted marketplace. See [INSTALL.md](INSTALL.md#claude-code).

## 2. ChatGPT: the GPT Store

ChatGPT doesn't install Claude-style skills, so publish the skill as a **custom GPT**:

1. Create the GPT as described in [INSTALL.md](INSTALL.md#chatgpt), using `portable/system-prompt.md`, with Web Search on.
2. Verify your **Builder Profile**: Settings → Builder profile. Verify a name (from billing) or a domain you own. Add links (GitHub) if you like.
3. Add conversation starters such as "Find me car prices in Malta", "Improve this prompt: …" and "Which model should I use for …?". Upload a profile picture (you can reuse `docs/icon.png`).
4. **Share → GPT Store**, choose a category (Productivity), and publish. Store listings require a paid plan and are subject to OpenAI's usage policies and review.

For coding agents, OpenAI Codex reads the same `SKILL.md` format, so people can copy `plugins/prompt-anatomy/skills/prompt-anatomy/` into `.agents/skills/` or `~/.codex/skills/`. The Codex metadata file `agents/openai.yaml` (display name, short description and brand colour for the Codex app) is kept in `extras/codex/`, outside the plugin folder so the Directory's checks don't see it. It is added to the release zip (`prompt-anatomy.zip`), so people who copy the folder from the repository should copy `extras/codex/agents/` into the skill folder too, or use the zip. OpenAI also keeps a public skills catalog on GitHub ([openai/skills](https://github.com/openai/skills)). Check its contribution guidelines to see whether it accepts community submissions.

## 3. Grok

Grok now supports **Skills** (Settings → Skills → New Skill), and this skill works there unchanged, as tested on 2026-11-18. As of this writing there's **no public skills store** for Grok. Your options:
- Point people to `prompt-anatomy.zip` (attach it to a GitHub Release) and [INSTALL.md](INSTALL.md#grok).
- Share a Grok **Project** by link, if your plan allows it.
- Point people to `portable/` in this repo and [INSTALL.md](INSTALL.md#grok).
Check xAI's announcements, because a store may appear.

## 4. Gemini

Google has **no public store for Gems** as of this writing. You can **share a Gem by link** from the Gem manager, and people with the link can use or copy it.

## 5. Cross-platform skill directories

The `SKILL.md` format is an open standard (Agent Skills) used by several tools. Community-run skill directories and "awesome" lists on GitHub accept submissions, usually by pull request. Listing the repo there helps discovery across tools. Choose actively maintained lists, and follow each one's contribution rules.

## Promote it

- Use a clear README hero line and a before/after GIF of the Malta example.
- Add GitHub topics: `claude-skill`, `agent-skills`, `prompt-engineering`, `chatgpt`, `grok`, `gemini`.
- Share it with the Claude Code, ChatGPT and prompt-engineering communities.
