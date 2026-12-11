# Troubleshooting

Run this first. It tells you what's wrong 90% of the time:

```bash
~/unleashed/scripts/unleashed-check.sh
```

## Install

| Problem | Fix |
|---|---|
| `npm: command not found` | Node.js is missing. Install Node.js 22 LTS, then retry. |
| `EACCES` / permission denied on `npm install -g` | Don't use sudo. Run: `mkdir -p ~/.npm-global && npm config set prefix ~/.npm-global && export PATH="$HOME/.npm-global/bin:$PATH"` and add that export to `~/.bashrc`. Retry. |
| `claude: command not found` right after install | Open a new terminal, or run `export PATH="$HOME/.local/bin:$PATH"` (where the Claude installer puts it). |
| Node version error | Codex and Gemini CLI need a recent Node.js (v20+). Install Node 22 LTS. |

## Sign in

| Problem | Fix |
|---|---|
| Claude: "Invalid API key" / not logged in | Run `claude` once and sign in through the link (you take over the bot's browser). Or set `ANTHROPIC_API_KEY` in the secure field. Claude Code needs Pro, Max, Team, Enterprise or a Console account. A free Claude account won't work. |
| Codex: device login disabled | Turn on device code login in your ChatGPT security settings (or ask your workspace admin). Or use an API key: secure field `OPENAI_API_KEY`, then `printenv OPENAI_API_KEY \| codex login --with-api-key`. |
| Codex: works in chat, not in `ask.sh` | Run `codex login status`. If it says not logged in, sign in again. |
| Gemini: keeps asking to sign in | Run `gemini` once interactively, choose "Sign in with Google", finish the sign-in. Or set `GEMINI_API_KEY` in the secure field. |
| Sign-in page won't open in the bot's browser | Ask the bot for the link and open it on your own phone/laptop. |

## Running

| Problem | Fix |
|---|---|
| `ask.sh` exit 124 | The model took more than 10 minutes. Split the task, or raise the limit: `UNLEASHED_TIMEOUT=1200 ask.sh ...` |
| `ask.sh` exit 3 | Unleashed is OFF. Say "unleashed on" (or delete `~/unleashed/OFF`). |
| `ask.sh` exit 4 | That model isn't installed. Install it (module 1) or use another. |
| Codex says "not inside a trusted directory" | Update Codex (`npm install -g @openai/codex@latest`). `ask.sh` already passes `--skip-git-repo-check`. |
| Empty answer | Check `~/unleashed/logs/` for the last log, then re-run `unleashed-check.sh`. Usually an expired sign-in. |
| Usage limit reached on Claude / ChatGPT / Gemini | That's your plan's limit with that company. Wait for it to reset, or use `council` less often. |

## Video → skill

| Problem | Fix |
|---|---|
| YouTube asks the bot to sign in / "confirm you're not a bot" | Copy the transcript yourself (video → "…more" → Show transcript) and paste it with "learn this:". |
| Video has no transcript | Send a written guide instead, or describe the steps and let the bot structure them. |
| Too many `Unclear` steps | The video shows instead of tells. Combine with GrokBot's own **Teach a task**: record yourself doing it once. |

## Still stuck?

Open an issue with: what you sent your GrokBot, the output of `unleashed-check.sh`, and the last file in `~/unleashed/logs/` (**remove anything private first**).
