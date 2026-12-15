# Shared instructions (every project)

Linked to `~/.claude/CLAUDE.md` by this repository's `setup.sh`, so they load in every project. A project's own
`CLAUDE.md` adds to them and wins where the two differ.

## Reply language

Always answer the user in Korean: every reply, summary, question and progress note. Code, commit messages, file
contents and reports keep their own language (English unless a file is already Korean).

## Working principles

Code work follows pstack's principles (`~/.claude/skills/principle-*/SKILL.md`; read a leaf only when it applies).
Names only:

- Encode Lessons in Structure: a rule becomes a check, not a sentence.
- Subtract Before You Add; Laziness Protocol: delete first, then the smallest change that solves it.
- Model the Domain; Boundary Discipline: one implementation per concept, validation at the boundaries.
- Prove It Works; Fix Root Causes: verify on the real artifact; fix where it first went wrong.
- Attack the Premise: after two failures on one premise, test the premise.
- Explain the Number: say why a number is what it is before reporting it.

The expensive pstack skills (poteto-mode, swarm, arena, the blinded ablation of no-prose) run only when the user asks.

## Existing data before new runs

Before starting any new experiment, however small, check whether data already collected can answer the question:
search the stored records and raw outputs for the quantity, compute it from them, and run something new only for
what they cannot answer. Say which existing data were checked and why they were insufficient. Choosing a metric or
hypothesis after looking at the data is fine when the result is then confirmed on data not used for the choice (a
held-out seed, scenario or condition), not by rerunning the same data.

## Expensive experiments

Before any run that takes more than about 30 minutes, or many conditions at once (a sweep, a batch, a training
campaign), even when the user asks for it:

1. **Judge its value first.** State which claim or contribution it supports, what each possible outcome would change
   in the paper or the next decision, and whether the outcome is already fixed by construction. Report this before
   writing code; if it does not move the novelty or a decision, say so instead of running it.
2. **Run a sparse sweep first.** The fewest conditions that can show the effect: the extremes and one middle point,
   one load, the morphologies or methods that matter, the control only where needed. It must already produce the
   quantity the claim uses.
3. **Report the sparse result, then decide** whether a dense sweep is needed and which part of it. Densify only where
   the sparse result leaves the conclusion open.

Use the cheapest model that answers the question, and keep long batches light on the machine (at most 4 workers,
`nice`).

## Research reporting

Every study, experiment report and progress summary ends in a result the paper's field grasps directly: for a robot
paper, what the robot does differently and what its designer should do differently, stated in the field's terms.
Mechanism-level quantities (contact depth, solver rows, model agreement) explain that result; they are not the
result. State the practical question first, then the evidence, the mechanism only as far as needed, and the takeaway
with its limits. Conditional guidance and negative results count; do not manufacture a recommendation the evidence
does not support. Each project's README or north-star says what its field-facing questions are.

Two tiers of reports, kept apart:

- **Experimental records** (e.g. `report/*/experimental/`): raw data first, with every detail that lets someone rerun
  or reanalyse the experiment (setup, parameters, versions, conditions, denominators, failures, data paths, scripts).
  Tables from the data; no interpretation or conclusions beyond what a reader needs to read the table.
- **Study reports** (e.g. `report/*/studyN/`): answer "what in this will interest the paper's readers, and what is
  new?" Lead with the reader-facing finding and its novelty, back it with evidence (raw tables may appear here too,
  with their source records cited), and state the limits.

## Paper writing

Before writing or reviewing a manuscript, or anything that feeds one (its figures, data, captions, outlines,
abstracts, review responses, replies proposing paper wording), read the paper folder's guiding files in full, in this
order. An earlier file decides; a later one follows it.

1. `README.md`: what each file is for.
2. `north-star.md`: the direction, meaning the problem, the contributions, and what is not claimed.
3. `SSoT.md` (where the paper has one): what the paper says, with its mathematics and numbers.
4. `writing-rules.md`: how this manuscript is written.
5. `~/workspace/claude-common/paper/general-paper-guideline.md`: rules for every paper.

Reading only the opening lines does not count; read a file again if it changed since. If what you are about to write
conflicts with these files, stop and tell the user instead of writing it. Subagents that write paper text get the
same instruction in their prompt. A project with more than one paper keeps their claims apart. When a claim or result
changes, change the paper's `SSoT.md` (and `north-star.md` if the direction moved) together with the manuscript.
