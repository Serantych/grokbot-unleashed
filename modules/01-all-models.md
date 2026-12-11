# Module 1: All models inside one GrokBot

Your GrokBot has its own computer with a terminal. That means it can install the official command-line tools of other AI companies and hand them work, exactly like you would on your laptop.

| Model | Tool | What it's best at (rule of thumb) |
|---|---|---|
| Claude | **Claude Code** (`claude`) | writing and fixing code, long careful edits, following complex instructions |
| GPT | **Codex CLI** (`codex`) | second opinion on code, reasoning, quick scripts |
| Gemini | **Gemini CLI** (`gemini`) | very long inputs, summarizing big documents, broad research |

> These are the official tools from Anthropic, OpenAI and Google. You sign in with **your own** account. Nothing here is a workaround: it's the same as installing them on your own laptop.

---

## What you need

| Tool | Account that works |
|---|---|
| Claude Code | Claude Pro, Max, Team or Enterprise plan, **or** a Claude Console (API) account |
| Codex CLI | ChatGPT Plus, Pro, Business, Edu or Enterprise, **or** an OpenAI API key |
| Gemini CLI | a Google account, **or** a Gemini API key |

You don't need all three. One is enough to start; `council` uses whatever is connected.

---

## Install (your GrokBot runs these, after asking you)

**Claude Code**
```bash
curl -fsSL https://claude.ai/install.sh | bash
# fallback if that fails:
npm install -g @anthropic-ai/claude-code
claude --version
```

**Codex CLI**
```bash
npm install -g @openai/codex@latest
codex --version
```

**Gemini CLI**
```bash
npm install -g @google/gemini-cli
gemini --version
```

If `npm install -g` fails with a permission error, don't use `sudo`. Set a user folder for global packages:
```bash
mkdir -p ~/.npm-global && npm config set prefix ~/.npm-global
echo 'export PATH="$HOME/.npm-global/bin:$PATH"' >> ~/.bashrc && export PATH="$HOME/.npm-global/bin:$PATH"
```

---

## Sign in (YOU do this part, not the bot)

**Claude Code**: the bot runs `claude` once. A sign-in link opens in the bot's browser. You take over the browser (or open the link on your own device if it shows one) and sign in. Then the bot exits with `/exit`.
API key instead? Put it in the secure field as `ANTHROPIC_API_KEY`.

**Codex**: the bot runs:
```bash
codex login --device-auth
```
It shows a link and a one-time code. **You** open the link on your phone or laptop and enter the code.
If it says device login is disabled, turn it on in your ChatGPT security settings, or use an API key in the secure field as `OPENAI_API_KEY` and the bot runs `printenv OPENAI_API_KEY | codex login --with-api-key`.
Check: `codex login status`

**Gemini CLI**: the bot runs `gemini` once and picks "Sign in with Google". Sign in through the link (take over the bot's browser or open it yourself).
API key instead? Secure field as `GEMINI_API_KEY`.

> 🔒 Never paste a password, code or key into the chat. If your GrokBot asks for one in chat, say no.

---

## Check

```bash
~/unleashed/scripts/unleashed-check.sh
```

Example output:
```
GrokBot Unleashed · check
------------------------------------------------
claude   installed 2.x.x   signed in   OK
codex    installed 0.x.x   signed in   OK
gemini   not installed                 SKIPPED
------------------------------------------------
2 of 3 models ready
```

---

## How your GrokBot uses them

All calls go through one helper, `~/unleashed/scripts/ask.sh`:

```bash
~/unleashed/scripts/ask.sh claude "Review this function for bugs: ..."
~/unleashed/scripts/ask.sh gpt    "Give me 3 other ways to solve this: ..."
~/unleashed/scripts/ask.sh gemini "Summarize this 200-page PDF: ..." < file.txt
```

`ask.sh` runs each tool in its **read-only / no-edits** mode by default and stops after 10 minutes. The other models answer; they don't change files on the bot's computer unless you explicitly ask for a write task.

Two skills sit on top:

- **`ask-model`**: picks the right model for the task (or the one you name) and returns its answer with a one-line note on which model answered.
- **`council`**: sends the same question to every connected model, compares answers, and gives you one final answer plus where they disagreed.

See [`skills/ask-model.md`](../skills/ask-model.md) and [`skills/council.md`](../skills/council.md).

---

## Usage and cost

Each model uses **your** plan with that company. A `council` call uses all of them at once, so use it for questions that matter, not for everything. Your GrokBot usage still counts for its own work (reading, comparing, writing the final answer).
