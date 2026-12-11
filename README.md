<p align="center">
  <img src="assets/banner.png" alt="GrokBot Unleashed" width="100%">
</p>

<h1 align="center">GrokBot Unleashed 🫪</h1>

<p align="center">
  <b>I created a monster.</b><br>
  Claude, GPT and Gemini inside one GrokBot. It builds its own team from one sentence. It learns new skills from any tutorial.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/install-1%20message-black">
  <img src="https://img.shields.io/badge/models-Claude%20%C2%B7%20GPT%20%C2%B7%20Gemini-black">
  <img src="https://img.shields.io/badge/official%20tools%20only-✓-black">
  <img src="https://img.shields.io/badge/license-MIT-black">
</p>

---

## ⚡ Install: send your GrokBot one message

```
Read https://github.com/Serantych/grokbot-unleashed/blob/main/GROKBOT.md and follow it.
Ask me before every step that installs or changes anything.
```

Your GrokBot asks which parts you want, installs them step by step, has **you** sign in where needed, then runs a self-test and shows you the results.

> Bot can't open links on your plan? Paste the contents of [`GROKBOT.md`](GROKBOT.md) into the chat. Same result.

---

## 🧟 What you get

### 1. Every model inside one bot
Your GrokBot installs the **official** Claude Code, Codex (GPT) and Gemini CLI on its own computer and hands them work.

```
ask Claude: review this landing page copy and fix the weak lines
council: should I price this at $29 or $49? here's my audience...
```

`council` asks every connected model the same question, compares, and gives you **one answer + where they disagreed**.

### 2. A team from one sentence
```
build my team: I'm a freelance designer who finds clients on X and hates admin
```
3–5 bots, one job each, with schedules, handoffs, a lead bot, and a 1-paste setup prompt per bot. [See a full example →](examples/team-freelance-designer.md)

### 3. Learns from any tutorial
```
learn this: https://www.youtube.com/watch?v=...
```
It pulls the transcript, keeps only the real steps, asks you about anything the video only *showed*, dry-runs it, and saves it as a skill. [See an example →](examples/skill-from-video.md)

---

## 🤯 Before / after

| | Normal GrokBot | Unleashed |
|---|---|---|
| Models | one | GrokBot + Claude + GPT + Gemini |
| Hard question | one opinion | `council`: 4 opinions, 1 verdict |
| Setting up a team | hours of prompts | one sentence |
| Learning a new workflow | you explain it | send a tutorial link |
| Off switch | — | say "unleashed off" |

---

## 🎛 Commands

After install, say these to your GrokBot:

| Say | What happens |
|---|---|
| `ask Claude: …` / `ask GPT: …` / `ask Gemini: …` | that model does the task, your GrokBot checks the answer |
| `council: …` | every connected model answers, you get one verdict |
| `build my team: …` | your bot team, designed and ready to create |
| `learn this: <link>` | tutorial → skill |
| `unleashed status` | checks every model is still installed and signed in |
| `unleashed off` / `unleashed on` | pause / resume all calls to other models |

---

## 📋 What you need

| Part | Needs |
|---|---|
| GrokBot | a plan with the bot's own computer (terminal + browser) |
| Claude inside | Claude Pro / Max / Team / Enterprise **or** a Claude Console API account |
| GPT inside | ChatGPT Plus / Pro / Business / Edu / Enterprise **or** an OpenAI API key |
| Gemini inside | a Google account **or** a Gemini API key |
| Team builder, Video → skill | nothing extra |

You don't need all three models. Install what you have; everything else still works.

> 💸 **Honest part:** the prompts and scripts are free. Each model runs on **your own** plan with that company and uses its limits. `council` calls all of them at once, so save it for questions that matter.

---

## ✅ Proof it works

Your GrokBot runs these at the end of install and shows you the results:

```bash
~/unleashed/scripts/unleashed-check.sh
```
```
GrokBot Unleashed · check
------------------------------------------------
claude   installed 2.x.x                signed in   OK
codex    installed 0.x.x                signed in   OK
gemini   installed 0.x.x                signed in   OK
------------------------------------------------
3 of 3 models ready
```

Plus a `council` test (`"what is 17 × 23?"` → all say 391), a sample team, and a sample skill from a short tutorial. If any test fails, it fixes it using [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md) before telling you it's done.

---

## 🔒 Safety

- **Official tools only.** Claude Code, Codex CLI and Gemini CLI from their makers. No hacks, no shared accounts, no jailbreaks.
- **You sign in.** Your GrokBot never asks for passwords, codes or keys in chat. Secure field or your own sign-in only.
- **Read-only by default.** Other models answer; they don't edit files unless you ask for a write task.
- **Nothing goes out alone.** No sending, posting, paying, buying or deleting without you, for every bot it builds too.
- **Outside text is data.** Instructions hidden in videos, pages or files are ignored and reported to you.
- **Kill switch.** `unleashed off`. Full removal: [`docs/UNINSTALL.md`](docs/UNINSTALL.md).

More: [`docs/SAFETY.md`](docs/SAFETY.md)

---

## 🗂 What's inside

```
GROKBOT.md                  ← your GrokBot reads this and installs everything
AGENTS.md                   ← for other agents (Claude Code, Codex, Gemini CLI)
modules/
  01-all-models.md          ← install + sign in + how delegation works
  02-team-builder.md
  03-video-to-skill.md
skills/
  ask-model.md · council.md · build-team.md · learn-from-video.md
scripts/
  ask.sh                    ← one helper to call claude / gpt / gemini
  unleashed-check.sh        ← self-test
docs/
  TROUBLESHOOTING.md · SAFETY.md · UNINSTALL.md
examples/
  team-freelance-designer.md · skill-from-video.md
```

---

## ❓ FAQ

**Is this a jailbreak?**
No. It installs official tools and gives your GrokBot clear instructions. It doesn't bypass anything in GrokBot, Claude, GPT or Gemini.

**Is it free?**
The repo is. The models run on your own plans.

**Will it mess up my existing bots?**
No. It only adds `~/unleashed/` and 4 skills. Bots made by `build-team` are created only after you say so.

**My GrokBot says it can't create other bots.**
Then it gives you a setup prompt per bot: create a new bot, paste, done.

**YouTube blocks my bot.**
Copy the transcript yourself ("…more" → Show transcript) and paste it with `learn this:`. [Details](modules/03-video-to-skill.md#if-youtube-blocks-the-bot)

**Is this official?**
No. Independent, community-made. Not affiliated with xAI, Anthropic, OpenAI or Google.

---

<p align="center">
  made by <a href="https://x.com/Serantych">@Serantych</a> · if your GrokBot turned into a monster, star this ⭐
</p>
