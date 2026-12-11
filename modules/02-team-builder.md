# Module 2: Team builder

**One sentence in → a full GrokBot team out.**

```
build my team: I'm a freelance designer who finds clients on X and hates admin
```

Your GrokBot designs 3–5 bots, each with **one job**, a schedule, what it can read, what it may write, who it hands work to, and a 1-paste setup prompt. With part 1 installed, it also picks which model each bot should lean on.

## How it works

```
 your sentence
      │
      ▼
 3 questions max ──► roster (3–5 bots, 1 job each)
                         │
                         ▼
                  diagram + handoffs
                         │
                         ▼
          1-paste setup prompt per bot
                         │
           you say "create them" ▼
     bots get created (or you paste each prompt)
                         │
                         ▼
     ~/unleashed/teams/<team>/ roster · diagram · bots
```

## Why one job per bot

One bot doing 6 jobs = one giant prompt that gets worse at all of them. One job per bot = short instructions, easy to fix, easy to see who broke what.

## What every bot gets

| Field | Example |
|---|---|
| Name · role | Scout · finds leads |
| Job | One sentence |
| Runs | weekdays 08:30, or on request |
| Reads | read-only by default |
| Writes | drafts and files only |
| Hands off to | which bot, with a `done / next / open` card |
| Model | grokbot / claude / gpt / gemini |
| Never | sends, pays, buys or deletes without you |

## Can it create the bots by itself?

If your plan lets a bot create other bots, it does it, one at a time, asking you each time. If not, it gives you each setup prompt in order: create a new bot, paste, wait for "ready". Same result, 30 seconds per bot.

Full example: [`examples/team-freelance-designer.md`](../examples/team-freelance-designer.md)
Skill file: [`skills/build-team.md`](../skills/build-team.md)
