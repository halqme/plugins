---
name: paragraph-writing
description: Use this skill when writing multi-paragraph logical arguments meant to be read continuously in any language—such as design proposals, long-form technical articles, papers, or detailed analytical reports—or when rebuilding a draft's logical structure from the paragraph level up. Guides the writer through audience framing, top-down tree outlining, topic and supporting sentences, paragraph transitions, parallel alignment, known-to-new flow, and structural verification. Do not use it for short documents or scan-first formats (incident reports, wikis, READMEs, notices, brief explanations or emails of a few paragraphs), surface-only copyediting where structure is fixed, literary or creative writing, or terse checklists and reference tables.
---

# Paragraph Writing

Clear prose is built through structure and paragraph design, not repaired afterward by polishing vocabulary.
This skill provides a language-independent workflow—grounded in four premises, seven writing steps, and seven structural checks (adapted from Yasumi Kurashima's paragraph-writing method)—for drafting multi-paragraph logical text or rebuilding an existing draft's structure and verifying it before finishing. Realize every step in the conventions, register, and grammar of the target language and genre.

## Four premises

Establish these four premises before drafting:

1. **Understand the reader's mental model.** Identify what the reader already knows, what they assume, and the situation in which they will read the text.
2. **Decide what to say and what to leave out.** Including everything weakens clarity; choose what to cut and what to keep during outlining.
3. **Use emphasis positions.** The start and end of a sentence—and the start and end of a paragraph—carry emphasis; place key points there and keep secondary details out of them.
4. **Treat the paragraph as the unit of thought.** Dedicate each paragraph to one topic in 4–8 sentences (a topic sentence, supporting sentences, and an optional concluding sentence) so readers can skim topic sentences alone without losing the thread. When a table, list, or figure carries the supporting details, the paragraph itself can be shorter.

## Using tables, lists, and figures

Parallel items, chronological sequences, and numerical comparisons may be presented as a table, list, or figure instead of prose sentences.

- When a table, list, or figure carries the supporting facts, keep the accompanying paragraph to its topic sentence plus only what cannot be read directly from the visual—such as interpretation, causality, or exceptions.
- Do not pad the paragraph to 4–8 sentences by repeating entries already shown in the table or list.

## Workflow

### Revising an existing draft

When rebuilding or revising an existing draft, diagnose its structure before editing wording:

1. Extract the overview and each paragraph's topic sentence (or infer its main claim if none is explicit) to reconstruct the draft's tree outline.
2. Run the **Skim test** (Check 1) and **Tree reconstruction test** (Check 7) on the existing text.
3. If both pass, you may keep the existing paragraph structure and move directly to Steps 6–7 or targeted edits.
4. If either fails, return to **Step 2** and rebuild the outline—including merging, splitting, or reordering paragraphs—while preserving the original draft's facts and claims.

### Step 0: [Setup] Prepare a draft workspace

For substantial multi-paragraph documents, create `./draft/` and `./draft/.gitignore` (containing `*`) so outlines, drafts, and verification notes stay untracked by version control.

- Suggested files: `./draft/outline.md` (premises, overview, tree outline), `./draft/draft.md` (body text), and `./draft/check.md` (verification results).
- Skip `./draft/` for chat-only requests where writing files is unnecessary.

### Step 1: [Structure] Write the overview paragraph

Lock in premises 1 and 2 (reader's mental model and scope), then state the document's conclusion and full picture in one overview paragraph.

- For a proposal, lead with the recommendation and rationale; for an analytical report, lead with the outcome and key takeaways (TL;DR).
- If you cannot write the overview paragraph, the structure is not settled yet—narrow the scope before drafting body paragraphs.

### Step 2: [Structure] Define topics and build the tree outline

Decompose the overview into topics small enough that each can be stated in one summary sentence, and arrange them in a blueprint.

- Model the blueprint as a **tree**: overview as the root, topics as trunks, topic sentences as branches, and supporting sentences as leaves (filled in at Step 4).
- Assign one paragraph per topic, and ensure every body sentence belongs to exactly one topic; split or reassign any sentence that spans two.
- Fix the topic order here, and write the outline to `./draft/` when using a draft workspace.

### Step 3: [Drafting] Write the topic sentences

Write one topic sentence per paragraph so that reading the overview and topic sentences alone conveys the document's full argument and logical flow.

Sentences fall into four types; only **abstract factual statements** and **arguable opinions** work as topic sentences (see [verification-guide.md](./references/verification-guide.md) for examples):

| Category          | Type                                                         | Usable as a topic sentence? |
| ----------------- | ------------------------------------------------------------ | --------------------------- |
| Factual statement | Abstract statement (a summary unpacked by following support) | Yes                         |
| Factual statement | Concrete statement (a self-contained fact or number)         | No                          |
| Opinion           | Arguable opinion (a claim that requires reasons or evidence) | Yes                         |
| Opinion           | Obvious opinion (a truism with no room for disagreement)     | No                          |

Match every topic sentence's granularity to its corresponding item in the overview.

### Step 4: [Drafting] Write the supporting sentences

Support each topic sentence by answering **What** (what it is), **Why** (why it holds), or **How** (how it works or is done).

- Order supporting sentences with one consistent logic: **chronological**, **causal**, or **order of importance**.
- Cut or relocate any sentence that does not directly support its paragraph's topic sentence.
- Add a concluding sentence only when needed, keeping prose-only paragraphs to roughly 4–8 sentences (paragraphs backed by a table, list, or figure may be shorter).

### Step 5: [Drafting] Connect the paragraphs

Make the logical relationship between adjacent paragraphs explicit: **addition**, **contrast**, **cause/effect**, **elaboration**, or **concession**.

- If you cannot state that relationship clearly, the defect is structural (wrong topic order or assignment), not stylistic—**return to Step 2 and fix the outline**.

### Step 6: [Revision] Align parallel paragraphs

Write peer paragraphs—parallel items, comparable examples, or equivalent procedural stages—with the **same direction, granularity, and internal order**.

- Unaligned peer paragraphs lead readers to hunt for an unintended difference in meaning; align them whenever no difference is intended.

### Step 7: [Revision] Flow from known to new

Open each sentence with **known information** (already introduced earlier or shared by the reader's mental model) and close it with **new information** (what the sentence adds).

- Apply the same known-to-new progression at both the sentence level and the paragraph level.
- Because sentence ends are emphasis positions, place the key point of the new information at the very end.

## Structural verification

Verify the finished draft against all seven checks below (templates and the rollback map live in [verification-guide.md](./references/verification-guide.md)). When any check fails, return to the responsible step rather than patching surface wording.

1. **Skim test**: Extract only the overview and every paragraph's topic sentence. Confirm that reading them alone conveys the conclusion and logical flow.
2. **Topic test**: Name the single topic of each paragraph and check sentence order. Confirm that no paragraph mixes two topics and no supporting detail precedes its topic sentence.
3. **Transition test**: Explain the logical link between every pair of adjacent paragraphs without filler transitions. Confirm that every link reflects sound topic order and assignment.
4. **Known-to-new test**: Inspect the opening of each sentence. Confirm that sentences start with known information rather than abrupt new concepts or unfamiliar proper nouns.
5. **Emphasis test**: Inspect the end of each sentence and each paragraph. Confirm that the unit's most important point sits in the emphasis position.
6. **Granularity test**: List all topic sentences in a table and check **correspondence** (1-to-1 coverage with overview items), **uniformity** (no outlier that is overly concrete or overly abstract), and **support balance** (no prose-only paragraph with far too many or too few supporting sentences; treat a table, list, or figure as part of a paragraph's support).
7. **Tree reconstruction test**: Rebuild the tree diagram from the finished text and compare it with the Step 2 outline. Confirm there are no isolated supporting sentences, no unsupported topic sentences, no sharply unbalanced sibling branches, and that any carry-over chain rejoins the main tree.

## Completion criteria

Finish only when all of the following hold:

- The reader's mental model, scope, and overview paragraph are settled.
- The overview and topic sentences alone carry the conclusion and logical flow.
- Every paragraph has one topic, a valid topic sentence, and What/Why/How support (in prose, or via a table, list, or figure with prose limited to interpretation, causality, or exceptions) in one consistent order.
- Adjacent transitions are clear, and peer paragraphs share direction, granularity, and internal order.
- Sentences and paragraphs move from known to new with key points in emphasis positions.
- All seven structural checks pass.
