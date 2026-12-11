# Shared instructions (every project)

Linked to `~/.claude/CLAUDE.md` by this repository's `setup.sh`, so they load in every project. A project's own
`CLAUDE.md` adds to them and wins where the two differ.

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
