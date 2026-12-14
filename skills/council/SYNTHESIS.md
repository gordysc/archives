# Synthesis rules

The master proposal is a new document, not a merge of paragraphs. Its reader never saw the proposals, so every section stands alone.

## Decide

- **Agreement first.** When all members agree, state the point once, tagged with all sources. Agreement is the backbone, and section 0 says how much of it there was.
- **Conflict.** For each point where members disagree, pick the position that the reviews' arguments support, not the majority alone. A reviewer that reverses its own design is strong evidence: say so.
- **Dissent.** When a member's review still disagrees with the decision, record the dissent in a "Recorded dissent" paragraph beside the decision. Give the dissent's best argument, and name the observable trigger that would flip the decision (a pilot result, a measurement).
- **Corrected claims.** Drop every number the reviews flagged as unmeasured, and every claim stated as a guarantee that a review disproved. Keep a number only as a target with the condition under which it is measured. Say in one place which claims were removed and why.
- **Gaps.** Every "all of them missed" item from every review gets a home in the body and a row in the gaps appendix. Two reviewers finding the same gap independently is worth saying.

## Structure

Start from [template.html](template.html). It holds the cover, contents, every component class and the appendix skeletons. Sections, in order:

0. **How this document was made**: the process flow, word counts, how much the members agreed, the notable reversal or dissent, and the meaning of source tags.
1. **Executive summary**: the thesis and a numbered table of the 10–12 decisions that define the result, each with source tags.
2. The brief's sections, in the brief's order, merged and deepened. Use the strongest member's concrete example as a running example through the whole document, if one exists.
- Then: risks, differentiation, open questions (each with a current recommendation).
- **Appendix A, decision log**: one row per conflict: topic, each member's position, resolution.
- **Appendix B, gaps**: gap, which review found it, where the body addresses it.
- **Appendix C, contributions**: one card per member, with what it was strongest on and its main contributions.

## Write

- Tag sources inline with `<span class="src">OPUS</span>` (one per member slug, plus `REVIEW` for an idea that came from a review). A tag means the source proposed or argued for the point, not that the others disagreed.
- Prefer tables for comparisons, signatures in `<pre><code>`, callouts for the running example, decisions with dissent, and honest limits, and figures for anything with shape (see Diagrams).
- Deliverable prose follows `~/.claude/rules/tech-writing.md` (Simplified Technical English). Technical names stay as they are.
- Concrete beats complete: one worked example, one real signature, one real number with its condition. Marketing language goes.

## Diagrams

A reader takes in a structure, a flow or a timeline faster from a figure than from prose. Draw one wherever the text describes one.

- **Coverage.** Every body section that describes a structure, a flow, a lifecycle, relationships or time gets at least one figure. Section 0 keeps its process flow. A typical master proposal has 6–10 figures. A section with no figure must be prose by nature, such as principles or open questions.
- **Pick by content.** Use the component in [template.html](template.html) that fits:

  | The text describes | Use |
  |---|---|
  | Layers or components and how they connect | `.diagram` (layers of boxes) |
  | Ordered steps, a pipeline, a journey | `.flow` |
  | Levels of maturity, trust or autonomy | `.ladder` |
  | Calls between components over time, the hardest journey | sequence figure |
  | Lifecycle of one entity, approval or failure states | state-machine figure |
  | Entities and their relations | data-model figure |
  | Phases, milestones, roadmap | timeline figure |
  | Position against named competitors | quadrant figure |

- **Start from the members.** Members drew Mermaid diagrams in their proposals. Redraw the strongest one as an inline SVG figure in the template's style, and show the design that the synthesis decided, not the one a member proposed. When members drew conflicting diagrams, the figure shows the resolution, and the decision log row names the conflict.
- **Number and refer.** Every figure has a `<figcaption>` that starts with `<b>Figure n.</b>` and says, in one sentence, what the reader should notice. The text refers to each figure by number before it appears.
- **Readable.** At most about 8 boxes per figure. Split a bigger one into an overview and a detail. Labels are words from the text, not new terms. Do not use a figure to repeat a table.

## Layout notes

- Only the contents, sections 0 and 1, the section where the technical body starts, and Appendix A start on a new page (`h1.newpage`). Every other `h1` flows, so section ends do not leave empty pages.
- Code blocks may break across pages. Cards, callouts, figures, diagrams and table rows do not.
- A grid of cards taller than half a page leaves gaps: split it into two grids or use a table.
