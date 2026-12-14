# Review brief template

Fill `{placeholders}` and write the result to `<root>/REVIEW_BRIEF.md`.

```markdown
# Review brief: cross-review of {Working title} proposals

{N} models independently answered {<root>}/BRIEF.md (read it first).
Proposals live in {<root>}/proposals/:
{- <slug>.md   (<Member>)   one line per member}

You wrote one of them. Your task: rigorously review the OTHER proposals (read them in full; re-read your own
only for comparison). Be candid and specific — this feeds a synthesis into one master proposal.

For each proposal you review, cover:
1. Strongest ideas worth keeping in the master proposal (cite section names).
2. Weaknesses, gaps, hand-waving, over-engineering, or technically wrong/risky choices — and why.
   Flag every unsupported number and every claim stated as a guarantee. Check each diagram: does it
   match the text, and what does it leave out?
3. Where it beats your own proposal (be honest), and where yours is better.
4. Specific disagreements, with your recommended resolution.

Then end with a section "Recommendations for the master synthesis":
- The top ~10 decisions the master proposal should adopt (and from which proposal).
- Conflicts between the proposals and how to resolve each.
- Anything all of them missed.

Write the review as Markdown to the path in your task message (~2,000–4,000 words).
Do not edit any other files. Do not commit. Reply with a 3-line summary.
```
