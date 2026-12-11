# Skill: council

**When to use**
The user says "council: …", or asks for the best possible answer to a question that matters (a decision, a tricky bug, a fact they'll rely on).

**Inputs**
- the question (required)
- context the user gave in this message (optional)

**Permissions**
Read-only. `~/unleashed/scripts/ask.sh` only.

**Steps**
1. If `~/unleashed/OFF` exists, say so and answer alone.
2. Run `~/unleashed/scripts/unleashed-check.sh --quick` to see which models are installed.
3. Write ONE self-contained version of the question (no private data unless the user asked). Ask each model for: the answer, the key reasoning in 3 bullets, and how confident it is (low / medium / high).
4. Send it to every installed model with `ask.sh`. Run them one after another; keep each answer.
5. Write your own answer too, before reading theirs in detail.
6. Compare: where do they agree? where do they disagree? who has the strongest reasoning? If they disagree on a fact, check it (search the web if you can) before deciding.

**Verify**
You have at least 2 answers (yours + 1 model). Every disagreement is either resolved or flagged.

**Return**
```
COUNCIL · <short question>

Final answer: <one clear answer>

Agree: <what all of them said>
Disagree: <who said what, and who's right + why>
Confidence: <low / medium / high>

Answers: claude ✓ · gpt ✓ · gemini ✗ (not installed) · grokbot ✓
```

**If it fails**
If a model errors, continue with the others and mark it ✗ with the reason.
