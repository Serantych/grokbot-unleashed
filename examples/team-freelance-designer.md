# Example: build-team output

> Input: `build my team: I'm a freelance designer who finds clients on X and hates admin`
> (Example output. Your GrokBot's will match your answers.)

## Roster

```
SCOUT · leads
Job: find 5 people on X each weekday who need a designer, with the post that shows it
Runs: weekdays 08:30
Reads: X search, your portfolio link
Writes: ~/unleashed/teams/design/leads.md
Hands off to: Pitch
Model: grokbot
Never: follows, likes or replies on its own

PITCH · outreach drafts
Job: write a 4-line DM draft for each lead, referencing their post
Runs: after Scout
Reads: leads.md, your past DMs that got replies
Writes: drafts only
Hands off to: you
Model: claude (via ask-model)
Never: sends anything

DESK · admin
Job: turn finished projects into invoice drafts and a "what's due" list
Runs: Fridays 16:00
Reads: projects.md
Writes: invoice drafts, due.md
Hands off to: Lead
Model: grokbot
Never: sends invoices or touches payments

CRITIC · second eye
Job: before you send a design, check it against the client's brief and list mismatches
Runs: on request ("critic: <file> vs <brief>")
Reads: the files you give it
Writes: a short review
Hands off to: you
Model: council (claude + gpt + gemini)
Never: edits your files

LEAD · board + daily summary
Job: read every handoff, keep board.md, send you one summary a day
Runs: weekdays 18:00
Reads: all team files
Writes: board.md, daily summary
Hands off to: you
Model: grokbot
Never: changes another bot's rules without your ok
```

## Diagram

```
 Scout ──leads──► Pitch ──drafts──► YOU (send or skip)
                                        ▲
 Desk ──due list──► Lead ──summary──────┘
                     ▲
 Critic ──review─────┘ (on request)
```

## Handoff card (every bot uses this)

```
Scout → Pitch · Tue 08:41
done: 5 leads in leads.md
next: one 4-line DM draft each
open: lead 3 has DMs closed, skip?
```
