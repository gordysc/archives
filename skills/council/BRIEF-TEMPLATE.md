# Brief template

Fill every `{placeholder}`. Keep the user's own wording where it carries a requirement. Pick one section list below, or merge two when the idea spans them, and add sections for anything the user named explicitly.

```markdown
# Brief: {Working title} — {kind of proposal, e.g. "product & architecture proposal"}

## What we are building
{Two to four sentences: what it is, who it is for, what "best in the world" means here.}

## The defining constraint
{The one thing that makes this idea hard or new, stated as a design pressure, followed by
the specific questions it forces. Example from a past council: "AI-native, MCP-first: most
heavy use comes from agents driven by the author", followed by a bullet list of what that implies
(data model for agents, context engineering, provenance, concurrency, guardrails...).}

## Your task
Write a bold, complete, opinionated proposal. Be specific, not generic. Cover at least:
{numbered section list from below, adapted}

## Output
Write your proposal as a single Markdown file at the path given in your task message.
Aim for depth (roughly {5,000–9,000} words). Do not write any code for the thing itself; this is a
proposal. Include 3–5 diagrams as Mermaid code blocks (```mermaid), each placed in the section it
explains and followed by one sentence that says what it shows. At minimum, draw the overall structure
(architecture, system or format), the hardest journey or flow, and the data model or the
roadmap. Do not edit any other files. Do not commit. When done, reply with a 5-line summary
of your key ideas.
```

## Section lists

**Software product / platform**
1. Vision and principles (why it wins, why now).
2. Target users, jobs to be done, key journeys (include the hardest journey).
3. Full feature inventory grouped by domain, marked MVP / later.
4. Domain and data model (key entities, relationships, the hard representation problem).
5. The defining-constraint layer in depth (APIs, protocols, signatures, flows).
6. System architecture: stack choices with justification, diagrams.
7. Security, privacy, ownership, portability, offline.
8. Phased roadmap, biggest risks and mitigations, open questions.
9. Differentiation versus named competitors, and what makes it rock solid.

**Business / venture**
1. Thesis and why now.
2. Customer segments, pains, jobs to be done.
3. Offer and product scope (MVP / later).
4. Business model, pricing, unit economics with stated assumptions.
5. Go-to-market and distribution.
6. Competition and moat.
7. Operations, team, key hires.
8. Milestones, risks, kill criteria.
9. Open questions and the cheapest experiments that answer them.

**Research / strategy question**
1. Framing: the precise question and what an answer must contain.
2. Current state of knowledge, with sources and their reliability.
3. Competing hypotheses or options.
4. Evidence for and against each.
5. Recommendation and the confidence in it.
6. What would change the recommendation.
7. Risks of acting and of not acting.
8. Next steps and how to measure them.

**Creative / content project**
1. Premise and promise to the audience.
2. Audience and comparable works.
3. Structure and format.
4. Core elements (characters, world, voice, or their equivalent).
5. Production plan, tools and pipeline.
6. Distribution and audience growth.
7. Risks and open questions.
