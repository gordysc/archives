---
name: council
description: Run a council of frontier models on an idea. Each model writes an independent proposal, each reviews the others, and you synthesize one master proposal as a PDF.
disable-model-invocation: true
---

# Council

A **council** is several frontier models from different vendors answering one brief alone, then critiquing each other, so the synthesis takes each model's strongest ideas and drops the errors the others caught. You are the chair: you write the brief, start the members, read everything, decide every conflict and write the master proposal. Members never see each other's work until the review round.

```mermaid
flowchart LR
  B[1. Brief] --> P[2. Proposals<br/>one per member, alone]
  P --> R[3. Cross-review<br/>each reviews the others]
  R --> S[4. Synthesis<br/>chair decides every conflict]
  S --> D[5. Render and check<br/>6. Deliver PDF]
```

Args: the idea (required), plus optional overrides for the members, the output folder, or "no PDF".

## Members

Default council, each at high effort:

| Member | `providerInstanceId` | `model` | `options` | File slug |
|---|---|---|---|---|
| Claude Opus 5.5 | `claudeAgent` | `claude-opus-5-5` | `{"effort": "high"}` | `opus` |
| GPT Astra 6.3 | `codex` | `gpt-6.3-astra` | `{"reasoningEffort": "high"}` | `gpt` |
| Gemini 4 Neon | `antigravity` | `gemini-4-neon` | `{"thought_level": "high"}` | `gemini` |

Call `orchestrator_capabilities` once before the first `delegate_task`. Confirm that every member's provider and model exist and take those option ids. If a member is missing, tell me and ask whether to run without it or with a substitute I name. Start members with `delegate_task` (`mode: "async"`), never the native Agent tool, because members span providers. All members of a round go out in one message. Completion wakes you: never poll.

## Layout

Default root: `docs/` in the current project. If that already holds a council, use `docs/council-<slug>/`.

```
<root>/BRIEF.md              the brief (step 1)
<root>/REVIEW_BRIEF.md       the review brief (step 3)
<root>/proposals/<slug>.md   one per member
<root>/reviews/<slug>-review.md
<root>/master/master-proposal.html  and  <Title>-Master-Proposal.pdf
```

Members start with no context. Every instruction they need is in a file, and the task message only points at it.

## 1. Brief

Write `<root>/BRIEF.md` from [BRIEF-TEMPLATE.md](BRIEF-TEMPLATE.md). Expand my idea into the template: keep every concrete constraint I gave, word for word where it carries weight, and pick the section list that fits the kind of idea. If the idea is too thin to brief (no audience, no goal, no constraint), ask me up to three questions first.

Done when the brief names the deliverable path pattern, a word range, at least six required sections, and the hard constraint that makes this idea hard.

## 2. Proposals

Start one member per row. Task text:

> Read `<root>/BRIEF.md` and follow it exactly. Write your proposal to `<root>/proposals/<slug>.md`. Work independently; do not read other files in `<root>/proposals/`.

Title each task `Proposal: <Member>`, role `design`. While they run, check the render tools with `command -v chromium pdfinfo pdftoppm montage`, and tell me now if one is missing. As each finishes, tell me in one line. Done when every member's file exists and is non-empty (`wc -w`).

## 3. Cross-review

Write `<root>/REVIEW_BRIEF.md` from [REVIEW-TEMPLATE.md](REVIEW-TEMPLATE.md). Start one review per member, all in one message. Task text:

> Read `<root>/REVIEW_BRIEF.md` and follow it exactly. You are the author of `<slug>.md`; review `<the other files>`. Write your review to `<root>/reviews/<slug>-review.md`.

Title `Review: <Member>`, role `review`. **While reviews run, read every proposal in full yourself**, in pages if a file is over the read cap. You cannot synthesize from summaries. Done when you have read every proposal end to end and every review file exists.

## 4. Synthesis

Read every review in full. Then write the master proposal by the rules in [SYNTHESIS.md](SYNTHESIS.md), starting from [template.html](template.html). Done when every conflict that any review raised has a row in the decision log, every gap any review raised has a row in the gaps appendix, every section of the brief has a home, and every section that describes a structure, a flow, a lifecycle, relationships or time has a numbered figure that the text refers to.

## 5. Render and check

Run `~/.claude/skills/council/render.sh <root>/master/master-proposal.html "<Title>-Master-Proposal.pdf"`. It prints the page count and writes a contact sheet. Read the contact sheet image. Fix half-empty pages, orphaned headings and tables that break into a gap, then render again. Read two dense pages and every page with a figure at full resolution (`render.sh` prints how). In each figure, look for text that overflows a box or crosses a border, and arrows that overlap labels. Done when no page is more than half empty except a section's last page, and the full-resolution pages and every figure read cleanly.

## 6. Deliver

Reply with: the PDF path as a link, the core thesis in a few bullets, how the reviews changed the result (reversals, recorded dissent, corrected claims), and the count of gaps that no single proposal covered. List the file layout. Offer once to publish it as a shareable page. Leave everything uncommitted unless I ask.
