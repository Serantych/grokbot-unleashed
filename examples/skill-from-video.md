# Example: learn-from-video output

> Input: `learn this: <a 12-minute tutorial on exporting a weekly analytics report to Google Sheets>`
> (Example output. The real one depends on the video.)

```
# Skill: weekly-analytics-to-sheet
Source: <link> (learned 2026-12-11)

When to use:
  Every Monday, or when the user says "update the analytics sheet".

Inputs:
  - analytics dashboard (user is signed in on the bot's browser)
  - target sheet: "Weekly stats"

Permissions:
  Read the dashboard. Write only to the "Weekly stats" sheet. Nothing else.

Steps:
  1. Open the dashboard → Reports → set range to "Last 7 days"
  2. Copy: visitors, sign-ups, top 3 pages
  3. Open "Weekly stats" → add a new row with today's date
  4. Paste the 5 numbers into columns B–F
  5. Add a note in G if any number moved more than 20% vs last week

Verify:
  New row exists, 5 numbers filled, no empty cells, date is today.

Return:
  "Week of <date>: visitors <n> (±%), sign-ups <n> (±%). Row added."

Unclear:
  (none, answered by user)
```

**Questions the bot asked:**
1. "The video clicks a button I can't hear named at 6:40. Is it 'Export' or 'Download'?" → *Export*
2. "Your dashboard may differ. Is it 'Reports' or 'Insights' in your account?" → *Insights*

**Dry run:** done on a copy of the sheet. 1 issue: the date format differed (fixed: `YYYY-MM-DD`).
