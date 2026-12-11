# General paper guideline

These rules apply to any paper we write. What one manuscript claims, its words, figures, numbers and build live in
that paper's own files (its `north-star.md`, `SSoT.md` and `writing-rules.md`). Where the two differ, the paper's own
files win. Project-specific rules (a venue's figure look, a manuscript's words) go there, not here.

## 1. Principles

- **Deliver, don't just present.** Getting the point across matters more than stating everything exhaustively. An equation or sentence that is complete and correct is useless if the reader cannot grasp it in one easy read. When precision and clarity pull apart, choose the form the reader gets the first time, and leave full derivations or edge-case checks to the repository or an appendix. Test each paragraph by asking whether a reader who reads it once comes away with its point.
- **End every study in the field's terms.** Each study or result section answers a practical question the paper's readers have (for a robot paper: what the robot or its designer does differently), and mechanism-level quantities only explain that answer. A section that ends in a mechanism without its consequence for the field is unfinished.
- **Lead with the strongest defensible thesis.** Papers are accepted because their core insight is clear, useful, and well-supported—not because they hedge away every possible objection. Never shrink a claim into blandness to avoid a reviewer's question. Instead, state the claim boldly within its true operating regime ("for light, stiff contacts...") and back it with mechanism and evidence.
- **Own the scope, don't apologize for it.** State the scope and limitations plainly once, in one concise paragraph of the Discussion or Conclusion, so the reader knows where the framework applies. No self-critique, apologetic hedging, or pre-emptive disclaimers ("we do not claim...", "admittedly...") scattered across the body.
- **Every strength in, weaknesses stated by us.** Put everything the work does well into the paper. A weakness the paper names is a stated scope; one the reviewer finds is a reason to reject. Never make a claim that is true only with a caveat: narrow the claim instead.
- **Don't open a can of worms.** Before writing a sentence, ask whether it opens a question the paper would then have to answer. Once a weakness is in the text, defending it takes one sentence after another, and the page limit cannot pay for them. Keep the high-level concept detailed, and keep what invites "why this value?" out of the body.
- **Keep the narrative clean (no clutter, no research diary).** Every sentence in the body must advance the argument: why the problem matters, how the mechanism works, what the evidence shows, and what the designer should do. Leave out details that distract from the story:
  - **Implementation trivia:** arbitrary grid sizes, seed counts, or solver tolerances belong in the repository or a compact setup table/appendix, not woven into narrative prose. A number appears in the body only if it carries a result or a physical scale the story needs.
  - **Design history and audit logs:** the paper presents the finished engineering framework and its rationale—not the chronological diary of what was tried, widened, dropped, or tuned during research. Explain *why* a metric or design choice makes physical sense, never *when* you thought of it.
  - **Bookkeeping and side sweeps:** secondary sensitivity checks belong in one compact robustness paragraph or an appendix, not interrupting every primary result.
- **Spoon-feed the reader.** The reader should never have to infer, recompute, or hunt across pages.
  - Say what to look at and what it shows in the sentence that points to it.
  - Name the comparison and its outcome explicitly: which is better, by how much, and why.
  - Lead every figure, table, and paragraph with its single takeaway.
  - Mark the focal method or key regime visually (bold in tables, strong blue in figures).
  - Define a symbol where it is first used, and restate it if it returns after a long gap.
  - Never leave a number without its physical meaning.
- **Captions match the text.** If the text says "associated with", the caption does not say "predicts".
- **Label evidence plainly, without self-diminishing words.** State the experimental medium directly ("in simulation", "on a 1-DoF hardware bench") rather than weakening valid results with words like "preliminary". When hardware exists, point directly to the figure that shows it.
- **Target reader.** An undergraduate who knows basic kinematics and control should follow why the problem exists, what was compared, and what the results mean without re-deriving every equation.
- **Situation, then name, then meaning.** Introduce each new concept in three steps: the physical situation first, then its name and symbol, then how to read its value in the results. Before an equation, state the physical question it answers. Read a dimensionless or ratio metric in plain words once.

## 2. Sections

- **Every section and subsection opens with its purpose.** Put the high-level goal first, then the questions or design requirements that serve it, then the specifics.
- **Abstract**, in the shape of "Attention Is All You Need":
  1. the dominant approach and why it is used, in one plain sentence;
  2. the gap or physical/hardware bottleneck that limits it;
  3. the core insight or framework in one sentence, named;
  4. what the experiments show, with one or two headline numbers and what they compare against;
  5. one sentence on the actionable design takeaway or generalization.
  Short declarative sentences, no hedges or qualifier chains, no implementation trivia, every number a result.
- **Introduction:** no equations and no raw experimental numbers. State the problem, the real-world tension, and the core findings in words, pointing to each section. Explicitly state "we introduce", "our key insight", and "our contributions".
- **Related work:** concise and constructive. Group prior work by approach, credit each line's achievement before noting its limit neutrally ("they do not address X") and the consequence of that limit. Keep citations grouped.
- **Method and design sections:**
  - Follow the order: concrete before abstract, physical question before equation, equation before engineering implication, concept before metric, requirement before solution.
  - Present each design or modeling choice by the requirement it serves and the failure mode it prevents (Chi et al., UMI).
  - Use active voice with the mechanism, model, or design as the subject.
  - Cite and state classical results briefly; never list them as contributions.
- **Results:**
  - Results are engineering claims, not figure narrations. Open the section with the questions it answers, and title each subsection or paragraph with its takeaway claim.
  - Default paragraph structure: **claim -> 1–3 key numbers with reference point (Fig./Table in parentheses) -> physical mechanism (why) -> engineering implication**. Mention a boundary condition only when that trade-off is itself part of the insight—not as a mandatory self-caveat at the end of every paragraph.
  - Never use "Fig. N shows..." as the subject. Never recite a table; interpret what the numbers mean.

### 2.1 Outline checklist (Animesh Garg, "HowTo Research Paper")

The order a paper's content is planned in; the same outline works for project planning and talks.

- **Problem statement:** the "what", clear to a broad audience in the area, with its input and output. One figure makes it clear: the money figure, Fig. 1.
- **Motivation and impact:** the "why", and the "so what": what changes if the solution works.
- **Prior work:** the key technical challenges and how earlier work meets them, the lines of work that inspire the solution, and the gap the state of the art leaves.
- **Intuition:** the "how", sometimes already in Fig. 1.
- **Key contributions:** a punchline summary. If it needs nuance rather than a crisp outcome, it needs work.
- **Technical details:** the approach in enough detail to follow, focused on the key innovation; one or two method figures.
- **Experimental setup and metrics:** a setup that tests the hypothesis with an independent metric, and the data, code and simulation used. Show the setup in a figure, in the appendix if space is short.
- **Experiments:** the results, qualitative and quantitative.

## 3. Sentences

- **Editing principles:**
  - Remove repetition and hedging, not reasoning. Explain *why* before *how*. Interpret results rather than narrating plots.
  - Cut: repeated claims, detailed recaps of earlier sections, prose that restates what an equation or table already displays directly, and defensive filler.
  - Keep: why an experiment is run, the logical bridge to the next question, an equation's physical meaning, the headline numbers, the step from observation to design insight, and clean definitions.
- **Read once, front to back.** Every sentence should make sense in the order it is read:
  - No "respectively" pairings; write one clause per item.
  - No "the former / the latter".
  - No symbol or term before it is defined, and no forward reference a sentence depends on to make sense.
  - Keep subject and verb close; avoid long nested clauses before the verb.
  - Repeat the noun if a pronoun has multiple possible referents.
- **No roadmap or announcement filler.** Cut "In this subsection, we...", "As a simple model...", and "We now show...". Start directly with the substance.
- **A self-evident fact belongs in a subordinate clause**, never its own sentence.
- **Plain physical wording.** Prefer concrete physical terms over vague metaphors.
- **No sentence split by a display equation.** Complete the lead-in sentence before the equation (ending with a colon or period) and start a fresh sentence afterward.
- **One message per paragraph**, stated in its first sentence. Connect sentences explicitly (thus, in contrast, as a result). Minimal parentheses, no semicolons, at most one or two numbers per sentence. Test: reading only the first sentence of each paragraph should carry the section's argument.
- **State results with conviction.** Never add conceding filler ("That much is expected", "admittedly", "we do not recommend..."). Answer likely objections with mechanism and evidence, not retreat.
- **No strong absolutes and no trivial claims.**
- **Define abbreviations at first use. Use one consistent name per quantity.**

## 4. Reference papers for register

- **Overall prose:** Stephen King, *On Writing: A Memoir of the Craft* (2000):
  - **Omit needless words.** Cut whatever does not advance the story, however clever it sounds.
  - **Plain words.** Choose the first clear word that fits.
  - **Few adverbs and qualifiers.** Replace adverbs with strong verbs or concrete numbers ("reduces ripple from 22% to 1.8%", not "significantly reduces").
  - **Active voice by default.**
  - **The paragraph is the unit.** One point per paragraph, varied sentence length, short enough to take in at a glance.
  - **Write for one smart colleague outside the subfield.**
- **Design rationale:** Chi et al., "Universal Manipulation Interface" (RSS 2024): requirement, choice, consequence.
- **Abstract delivery:** Vaswani et al., "Attention Is All You Need" (NeurIPS 2017).
- **Equations in methods:** PLATO (arXiv 2602.05156): one intuitive lead-in sentence before an equation and one plain sentence of its meaning after it.

## 5. Figures and tables

- **Placement:** place a figure on the page where the text first discusses it; define the float in the section that cites it.
- **Style:** follow [figures4papers](https://github.com/ChenLiu-1996/figures4papers) (`scientific-figure-making/SKILL.md` and `references/design-theory.md`):
  - top and right spines off;
  - frameless legends, or a separate legend strip when panels are crowded;
  - no grid or a faint one;
  - explicit y-limits around the data;
  - 2–4 curves per axis, with bands for spread;
  - consistent font sizes, line widths, and color semantics across a row;
  - focal method/regime in strong blue, comparator in warm red, references in grey;
  - hatching or distinct markers so greyscale print stays legible.
  The paper's SSoT wins where it differs.
- **Draw at print size**, labels 6–7 pt. Inspect the rendered page before committing.
- **No wasted canvas.** Enlarge content or trim height rather than leaving empty space.
- **Symmetry.** Equal panel widths, aligned slots, consistent arrow lengths, and uniform label positions.
- **Symbols match the text.** Never label a measured quantity with the symbol of a theoretical bound.
- **Physical meaning first.** No decorative trend lines; show only the statistics that support the claim.
- **Captions and text do not overlap.** The caption says what the figure shows: panels, encodings, conditions, and how to read them. The text says what it means: the claim and the numbers it needs. A sentence that would fit in both belongs in one of them, never in both; when a caption repeats the text's reading or the text re-describes the panels, cut one. Detail the reader needs to read the figure but that would break the text's flow (setup particulars, conditions, what a marker or color encodes, how a quantity was measured) moves from the text into the caption.
- **Sample size and spread go in the caption.** The caption states n (trials, seeds, episodes) and what a bar or band shows (standard deviation, 95% interval, min–max). The text keeps only the spread a claim needs.
- **Tables stay clean.** Title-only caption; self-explanatory row and column labels; interpretation belongs in the citing text.

## 6. Scientific honesty, revision, and review

- **Transparent modeling, not audit-log prose.** Clearly separate what is derived from first principles, what is fitted (and on which conditions), and what is tested on held-out conditions or hardware. Never present a fitted constant as derived from first principles—simply state the fit set and the held-out test set in one plain sentence. Do **not** use clinical-trial jargon ("pre-registered", "predeclared", "retrodiction", "committed predictions") or narrate abandoned experiments.
- **Fair comparison.** Give a baseline the same budget, tuning effort and requirements as the proposed method, and say in one sentence what was matched. If showing that the comparison is fair would take explanation after explanation (a can of worms in the body), keep that one sentence in the body and move the details to the appendix or the repository.
- **Name the reference.** Say whether a result agrees with a physical measurement or with another model. Agreement between two unvalidated models is model agreement, not accuracy.
- **Every number traces to its source, at a meaningful precision.** Each number in the paper can be traced to committed data and the script that produced it. Report no more significant figures than the measurement's precision and the run-to-run variation support.
- **A hypothesis shaped by the results is legitimate** and is labelled as such. State each hypothesis with what would refute it, and never present a rule found after the results as fixed before them.
- **No defensive bloat in revisions.** Answer a reviewer critique by sharpening the claim, strengthening the evidence, or clarifying a figure—never by tacking on pre-emptive caveats. When adding a sentence during revision, cut or tighten an existing one. Strip out leftover defensive sentences from earlier drafts.
- **Review rounds:** three independent reviewers use the venue's review form verbatim, reading only the compiled PDF. Log scores and recurring critiques per round, and prioritize fixes that strengthen the core contribution over defensive patching.
