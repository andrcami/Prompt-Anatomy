# Platform Guide: Formatting and Model Recommendations

Read this when formatting the final prompt for a platform (Step 3) or recommending a model (Step 4).

> **Last reviewed: 2026-12-14.** Model line-ups change every few months. The Claude entries were checked against Anthropic's models overview on that date (no change since 2026-11-15). The OpenAI, xAI and Google ladders were researched on that date from news coverage, the providers' own help and developer documentation where it could be read, and third-party model trackers (see the notes under each table). Names backed only by third-party sources are marked *(unverified)*. All non-Claude names are **examples of a tier**, not guaranteed to be current. Always recommend by tier first ("the top reasoning model"), give the example name, and tell the user to pick the newest model in that tier in their model picker. Never invent a model name.

## Contents
1. Claude (Anthropic)
2. ChatGPT / OpenAI
3. Grok (xAI)
4. Gemini (Google)
5. Other assistants (Copilot, Perplexity, Meta AI, Mistral, DeepSeek, local models)
6. Image generators
7. Task → tier cheat sheet

---

## 1. Claude (Anthropic): the Claude apps, the coding app, the developer platform

**Formatting** (from Anthropic's prompting best practices):
- Be clear and direct. Treat Claude as a brilliant new employee who lacks context. Test: would a colleague with minimal context understand the prompt?
- Explain the reason behind instructions. Claude generalizes from the reason ("this will be read aloud by text-to-speech, so avoid ellipses").
- Use XML tags to separate parts: `<context>`, `<task>`, `<requirements>`, `<examples>`, `<output_format>`, `<document>`. Use consistent, descriptive tag names, and nest them for hierarchy.
- Give 3–5 varied examples wrapped in `<example>` tags when format or tone matters.
- Set a role in one sentence at the top, or in the system prompt or Project instructions.
- For long documents, put them first (in `<document>` tags) and the question last.
- If you want Claude to go beyond the literal request, ask for it explicitly ("include as many relevant features as possible").
- Use numbered steps when the order or completeness of steps matters.

**Where reusable prompts go:** Project instructions (Claude apps), custom Skills, project instruction files (coding app), or the system prompt (developer platform).

**Models: the ladder** (names verified 2026-12-14). This matches the ladder in SKILL.md Step 4. Pick the **lowest tier that does the job well**:

| Tier | Model | Use for |
|------|-------|---------|
| Simple | **Claude Haiku 5.5** | Simple, single-step, easy-to-check work: lookups, summaries, short rewrites, classification, extraction |
| **Default** | **Claude Sonnet 5.5** | Everyday work: writing, comparisons, analysis, Q&A, a single research question with web search. **When in doubt, Sonnet.** |
| Complex | **Claude Opus 5.5** | Genuinely complex, multi-step work with connected decisions and trade-offs, planning, deep analysis, non-trivial code |
| Hardest | **Claude Fable 5.2** | The hardest open-ended work: deep multi-source research, long-running multi-step tasks |

*Where the default comes from:* Anthropic's developer docs ("Models overview") suggest starting with Opus 5.5 for most API workloads. Anthropic's Claude Enterprise consumption guide says "when in doubt, Sonnet" for chat use. This skill is mostly used in chat, so it follows the consumption guide: default to Sonnet, and step up only when you can name the extra complexity. Judge cost per finished task, not per request.

All four have adaptive thinking and a very large context, and on the API the **effort** level trades depth for speed. **Modes to mention:** web search (for current facts and prices), Research (for multi-source reports), attached files or Projects (for long documents).

---

## 2. ChatGPT / OpenAI: ChatGPT, custom GPTs, OpenAI API

**Formatting** (from OpenAI's "Best practices for prompt engineering with the OpenAI API"):
1. Use the latest, most capable model. Newer models are easier to prompt.
2. Put instructions at the **beginning**, and separate instructions from context with `###` or `"""`.
   For example: start with the instruction ("Summarize the text below as a bullet point list of the most important points."), then a line `Text:`, then the text itself between two lines of three double quotes.
   With headed sections, the first section is the task (`### Task`: what to produce, how many, for which platform and goal). Role, background, writing rules and output format come after it, never before.
3. Be specific and detailed about context, outcome, length, format and style.
4. Show the output format with an example or skeleton (`Company names: <comma_separated_list>`). This also makes output easier to parse.
5. Start zero-shot. If that doesn't work, go few-shot (a couple of examples). Only then consider fine-tuning (API).
6. Cut fluffy descriptions. Write "Use a 3 to 5 sentence paragraph", not "fairly short, a few sentences only".
7. Say what to do instead of only what not to do. For example: "instead of asking for PII, refer the user to the help article".
8. For code, use leading words to nudge the pattern: end the prompt with `import` for Python or `SELECT` for SQL.
9. API: the "Generate Anything" feature can draft a prompt from a description.

**Parameters (API):** `temperature` near 0 for factual work, extraction and Q&A, and higher for creative work. The maximum output length is a hard cut-off, not a length control. `stop` sequences end generation.

**Reasoning vs. GPT models:** reasoning ("thinking") models do their own step-by-step reasoning. Keep their prompts direct and goal-focused, and skip "think step by step". Standard GPT models benefit from more explicit structure and steps.

**Where reusable prompts go:** custom GPT instructions (about 8,000 characters), ChatGPT Custom Instructions (short boxes, about 1,500 characters each), Projects, or the `system`/`developer` message (API).

**Model ladder** (same shape as the Claude ladder; pick the **lowest tier that does the job well**). ChatGPT now picks depth with a **thinking level** (Instant, Medium, High, Extra High, Pro) rather than separate model names:

| Tier | What to pick in ChatGPT | In the API | Use for |
|------|-------------------------|------------|---------|
| Simple | **Instant** | The current cheapest model (**GPT-6 Luna** *(unverified)*) | Lookups, summaries, short rewrites, classification, extraction |
| **Default** | The default selection (Instant or **Medium**) | The current workhorse (**GPT-6.2 Sol**) | Everyday writing, comparisons, single research questions (with Search on). **When in doubt, use this.** |
| Complex | **High** or **Extra High** thinking | The current flagship (**GPT-6.3 Astra**) | Multi-step work with connected decisions, maths, strategy, complex code |
| Hardest | **Pro** (Pro, Business and Enterprise plans) or **Deep research** | The flagship at the highest reasoning effort | The hardest problems, multi-source research reports |

*Names (checked 2026-12-14):* News coverage confirms **GPT-6.3 Astra** as the new ChatGPT flagship (announced 11 Dec 2026), following **GPT-6.2 Astra** and **GPT-6.2 Sol** (17 Nov 2026; Sol is the cheaper everyday model, close to Astra at about a fifth of the cost). OpenAI's help articles describe the thinking levels above, with Pro on Pro, Business and Enterprise plans, and Free and Go plans on a smaller **Luna** model. Those help articles mix version numbers (5.6, 6 and 6.2), so the exact model behind each level may differ by plan. The roles of **Luna** (cheapest) and **GPT-6.1 Terra** (fast) come from third-party trackers only *(unverified)*. Recommend by tier, and tell the user to pick the newest model in that tier in ChatGPT's model picker.

**Modes to mention:** Search (current facts and prices), Deep research (thorough multi-source reports), files you add and data analysis (spreadsheets, PDFs), image generation.

---

## 3. Grok (xAI): the X app, xAI API

**Formatting:**
- Grok follows the same general principles. Use plain, labeled sections (Role / Context / Task / Requirements / Output format) or an acronym framework from `frameworks.md` (A.P.E., R.A.C.E., C.O.A.S.T. and others). These are popular with Grok users, but they aren't Grok-specific.
- Grok has real-time access to **X (Twitter) posts** and the web. For trends, sentiment or breaking news, say so explicitly: "Search recent X posts and the web from the last 7 days and cite your sources."
- State the tone you want explicitly. Grok's default voice can be casual or witty, so ask for "neutral, professional" if that matters.

**Where reusable prompts go:** Custom Instructions (in the app's preferences), Projects, or the system message (API).

**Model ladder** (same shape as the Claude ladder; pick the **lowest tier that does the job well**):

| Tier | What to pick in Grok | Use for |
|------|----------------------|---------|
| Simple | The **Fast** option (a fast model such as **Grok 4.3**, or **Grok 4.20** non-reasoning) | Quick answers, short rewrites, high volume |
| **Default** | The default (**Auto**) | Everyday writing, comparisons, single questions. Turn on **X search** for trends and sentiment. **When in doubt, use this.** |
| Complex | **Expert** (the flagship, **Grok 4.7**, with reasoning) | Multi-step reasoning, analysis, planning, coding |
| Hardest | **Heavy** (top plans) or **DeepSearch** | The hardest problems, multi-source research |

*Names (checked 2026-12-14, unverified):* Third-party summaries of xAI's developer docs (last updated 26 Nov 2026) name **Grok 4.7** (21 Sep 2026) as the flagship, and quote xAI recommending it for everything else, including code, which is why the separate coding row is gone. Grok 4.6 and 4.5 are earlier releases. A **Grok 4.8** was teased for early December but had not shipped by 3 Dec, and **Grok 5** is still unreleased. In the Grok app, the Expert and Heavy modes are reported to run on Grok 4.7. The **Auto** and **Fast** labels, and whether DeepSearch is still offered under that name, are carried over from the last review *(unverified)*. xAI's own documentation couldn't be checked from here. Recommend by tier, and tell the user to pick the newest model in that tier.

**Modes to mention:** DeepSearch (multi-source research), Expert (reasoning), X search (social trends).

---

## 4. Gemini (Google): the Gemini app, Gems, AI Studio, Vertex AI

**Formatting:**
- Use clear headings or bullet sections. Give the persona, task, context and format explicitly.
- With long context (documents, video, large files), put the instruction at the start or the end and refer to the material by name.
- Gemini integrates well with Google services (Gmail, Docs, Drive, Maps). Mention them when relevant ("use my Drive file X").

**Where reusable prompts go:** Gems (custom instructions), or system instructions (AI Studio / API).

**Model ladder** (same shape as the Claude ladder; pick the **lowest tier that does the job well**). The Gemini 4 line drops the old Pro / Flash names, and the app's picker now describes each model by what it's for:

| Tier | What to pick in the Gemini app | In the API | Use for |
|------|--------------------------------|------------|---------|
| Simple | **Everyday help** (Gemini 4 Hydrogen) | **Gemini 3.8 Flash**, or **Gemini 3.5 Flash-Lite** for bulk | Quick answers, short rewrites, high volume |
| **Default** | **Auto** | **Gemini 4 Hydrogen** *(unverified)* | Everyday writing, comparisons, single questions. **When in doubt, use this.** |
| Complex | **Deeper analysis** (Gemini 4 Neon) | **Gemini 4 Neon** | Multi-step analysis, long documents, high-volume coding |
| Hardest | **Code & complex work** (Gemini 4 Carbon) or **Deep Research** | **Gemini 4 Carbon** | The hardest reasoning and coding, multi-source research |

*Names (checked 2026-12-14):* Tech press confirms the Gemini 4 family: **Carbon** (10 Nov 2026, Google's strongest reasoning model), **Hydrogen** (12 Nov, the everyday model that replaces Flash), and **Neon** (18 Nov, close to Carbon quality at Flash speed, replacing Argon in the app). Google's API docs list **Gemini 3.8 Flash** and **Gemini 3.5 Flash-Lite**. Gemini 4 Argon is deprecated and moves to Carbon from 15 Dec 2026. Gemini 2.5 Pro and 2.5 Flash were retired on 1 Dec 2026, and Gemini 3.1 Pro, the last "Pro", is being phased out. Using Hydrogen as the API default is a guess from its app role *(unverified)*. Recommend by tier, and tell the user to pick the newest model in that tier.

**Modes to mention:** Deep Research, Google Search grounding, attached files and video, Canvas.

---

## 5. Other assistants

- **Microsoft Copilot:** web-grounded by default. Good for Microsoft 365 documents. Use clear task and format sections.
- **Perplexity:** search-first. Ideal for current facts and prices. Ask for sources, a date range and region. Choose the model in the app's preferences, and use "Research" mode for depth.
- **Meta AI, Mistral (Le Chat), DeepSeek, local models (Llama, Qwen and others):** use the generic skeleton from `anatomy.md` with plain-text headings. Smaller or local models need **more explicit structure and examples**, and they can't browse unless a tool is connected. Tell the user they'll need to supply current data.

---

## 6. Image generators (Midjourney, DALL·E / GPT image, Imagen, Grok Imagine, Stable Diffusion, Firefly)

Write a compact descriptive prompt, not instructions:
`[subject + action], [scene], [style/medium], [mood], [lighting], [composition/camera], [colour palette], [details]` plus the aspect ratio (e.g. 16:9; Midjourney has its own aspect-ratio parameter, and elsewhere you state it in words).
- Put the most important element first.
- Use concrete visual nouns and adjectives. Avoid abstract goals ("make it engaging").
- Use negative prompts only where supported (Midjourney's "no" parameter; a "negative prompt" field in Stable Diffusion).
- For text in the image, quote it exactly and keep it short.

---

## 7. Task → tier cheat sheet

| Task | Tier | Mode | Why |
|------|------|------|-----|
| Current prices, listings, news | Default / balanced (Claude Sonnet 5.5) | **Web search on** (or Deep research for a full report) | Model memory is out of date; it needs live data |
| Market or competitor research report | Top reasoning | Deep research / Research | Many sources, synthesis |
| Hard maths, logic, strategy | Top reasoning | Thinking on | Benefits from deliberate reasoning |
| Complex, multi-step coding | Complex or hardest tier (Claude Opus 5.5 / Fable 5.2) | A coding assistant | Long, multi-step work |
| Everyday writing, emails, summaries | Default / balanced (Claude Sonnet 5.5, ChatGPT's default, Gemini 4 Hydrogen, Grok Auto) | Standard | Fast and good enough |
| Long document or contract review | Top or balanced, with a large context | Attached files / Projects | Needs the whole document in view |
| Bulk classification or extraction (API) | Fastest (Claude Haiku 5.5, OpenAI's cheapest model, Gemini 3.5 Flash-Lite) | Batch | Cheap and fast at scale |
| Social trends, X sentiment | Grok | X search | Direct access to X data |
| Images | The platform's image model | Image generation | Different prompt style (see §6) |
