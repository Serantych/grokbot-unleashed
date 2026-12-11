# Module 3: Video → skill

**Send your GrokBot a tutorial. It turns it into a skill it can run.**

```
learn this: https://www.youtube.com/watch?v=...
```

## How it works

```
 link ──► transcript ──► steps only ──► draft skill ──► your answers ──► dry run ──► saved skill
            (browser)    (no intro,      (standard        to "Unclear"     (test data)
                          no sponsor)      format)
```

1. Your GrokBot opens the page and pulls the transcript.
2. It keeps only the steps you'd actually do.
3. Anything the video **shows but doesn't say** ("click here") gets marked `Unclear`.
4. It asks you about the unclear parts.
5. It dry-runs the skill on test data.
6. You say ok → it's saved as a skill every bot can use.

## Works best with

- Setup and how-to tutorials ("how to set up X", "how to automate Y")
- Tutorials where the creator says what they click
- Written guides and blog posts (even easier: no transcript needed)

## Doesn't work well with

- Videos with no speech or captions
- "Watch me design" videos where it's all taste and no steps
- Steps that only exist on screen. Your GrokBot will ask you about those instead of guessing.

## If YouTube blocks the bot

Sometimes YouTube asks cloud computers to sign in. Then:
1. Open the video yourself → "…more" → **Show transcript**
2. Select all → copy → paste it to your GrokBot with "learn this:"

Same result.

## Honest note

This learns from what the tutorial **says**. Your GrokBot can't watch your screen this way. For a task you do yourself, use GrokBot's own **Teach a task** (record it once) and combine both: tutorial for the "what", your recording for the "how in my setup".

Skill file: [`skills/learn-from-video.md`](../skills/learn-from-video.md)
Example: [`examples/skill-from-video.md`](../examples/skill-from-video.md)
