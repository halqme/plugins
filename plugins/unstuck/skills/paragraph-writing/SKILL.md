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

Each step leaves a file in `./draft/`. Writing the intermediate artifacts is the method, not bookkeeping: the outline, the topic-sentence text, and the reader's reports are what the later steps and checks operate on. Do not run the steps only in your head, even for a chat-only request.

### Revising an existing draft

When rebuilding or revising an existing draft, read it before restructuring it. The original's claims include their weight: which point is the conclusion, which is a concession or caveat, and which results the author puts forward. Restructuring may move them; it must not promote or demote them.

1. **Ask what the author is saying.** Have the reader (see [Reader review](#reader-review)) read the original draft and answer: what is the author's main point, which points support it, which are concessions or secondary, and which concrete results the author puts forward. Record the answer in `./draft/outline.md` as the original's claim hierarchy.
   - If the answer is clear and grounded in the text, it fixes the overview for Step 1: the same conclusion, concessions kept as concessions, and the results the original puts forward kept in the overview.
   - If the reader cannot settle the main point, or settles on one you would not, the author's intent is ambiguous. If you can ask the user, show the candidate overview and the top level of the tree and ask one question about which point leads. If you cannot ask, choose and record the assumption in `./draft/check.md`.
2. Extract the overview and each paragraph's topic sentence (or infer its main claim if none is explicit). Save them to `./draft/topics.md` and the reconstructed tree to `./draft/outline.md`.
3. Run a **reader review** on `topics.md`, then the **Skim test** (Check 1) and **Tree reconstruction test** (Check 7) on the existing text.
4. If both pass, you may keep the existing paragraph structure and move directly to Steps 6–7 or targeted edits.
5. If either fails, return to **Step 2** and rebuild the outline—including merging, splitting, or reordering paragraphs—while preserving the original draft's facts, claims, and claim hierarchy.

### Step 0: [Setup] Prepare a draft workspace

Create `./draft/` and `./draft/.gitignore` (containing `*`) so the working files stay untracked by version control. Keep these files up to date as you go:

| File                 | Written at | Contents                                                         |
| -------------------- | ---------- | ---------------------------------------------------------------- |
| `./draft/outline.md` | Steps 1–2  | Reader's mental model, scope, overview paragraph, tree outline   |
| `./draft/topics.md`  | Step 3     | The overview paragraph and every topic sentence, in order, alone |
| `./draft/draft.md`   | Steps 4–7  | The body text                                                    |
| `./draft/check.md`   | Reviews    | Each reader report, what you changed in response, and the checks |

### Step 1: [Structure] Write the overview paragraph

Lock in premises 1 and 2 (reader's mental model and scope), then state the document's conclusion and full picture in one overview paragraph.

- For a proposal, lead with the recommendation and rationale; for an analytical report, lead with the outcome and key takeaways (TL;DR).
- If you cannot write the overview paragraph, the structure is not settled yet—narrow the scope before drafting body paragraphs.

### Step 2: [Structure] Define topics and build the tree outline

Decompose the overview into topics small enough that each can be stated in one summary sentence, and arrange them in a blueprint.

- Model the blueprint as a **tree**: overview as the root, topics as trunks, topic sentences as branches, and supporting sentences as leaves (filled in at Step 4).
- Assign one paragraph per topic, and ensure every body sentence belongs to exactly one topic; split or reassign any sentence that spans two.
- Fix the topic order here, and write the overview and tree outline to `./draft/outline.md`.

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

- A topic sentence must make sense when read right after the previous topic sentence, without the supporting sentences in between. A demonstrative that points back to earlier topic sentences ("these two problems") is fine, because a skimming reader has just read them. When the referent appears only in the previous paragraph's support, name it instead ("the manual approval step").
- Keep each topic sentence to its one claim, stated plainly. Do not pack the background, the cause, and the result into it to make it self-contained; that context belongs in the overview or the supporting sentences.
- Do not introduce a label, option name, or term in a topic sentence before the reader has been told what it stands for.
- Save the overview and the topic sentences, in order and with nothing else, to `./draft/topics.md`, then run the first **reader review** on it before writing any supporting sentences. Fixing structure here is far cheaper than after the body exists.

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
- In topic sentences, the known information must be something a skimming reader has seen: the overview or an earlier topic sentence (see Step 3).

## Reader review

Rereading the text as its reader is part of the method. An LLM can make that reader real: a separate agent that knows only what the actual reader knows, not the writer's intent, notes, or source material.

**Who reads.** If your environment can launch a subagent (a fresh agent without this conversation's context), use one as the reader. Give it only:

- the reader's mental model from `outline.md` (who they are, what they already know, why they are reading), written as a role to play;
- the text under review (`topics.md` or `draft.md`);
- the questions below.

Do not give it the overview you intended, the tree outline, the brief, or the source material, and do not explain what you meant. If no subagent is available, do the review yourself in a separate pass: reread only the file under review, answer the same questions in writing, and judge only from what is on the page.

**First review: `topics.md` (after Step 3).** Ask the reader to:

1. Summarize, in its own words, the document's conclusion and the line of reasoning that leads to it.
2. Point to each topic sentence where it could not tell what was being claimed, or why that claim comes next.
3. List every term, label, or reference it met before learning what it meant.

Compare the reader's summary with your overview. A mismatch is a structural defect: return to Step 1, 2, or 3, not to wording.

**Second review: `draft.md` (after Step 7).** Ask the reader to read the whole text and report:

1. Where it lost the connection between adjacent paragraphs.
2. Where a sentence or paragraph felt off-topic, out of order, or repetitive.
3. Where it was tempted to skip ahead, and why.
4. Its summary of the conclusion, as in the first review.
5. When revising an existing draft: the same main-point question it answered for the original. Compare the two answers. A point promoted, demoted, or dropped relative to the original's claim hierarchy is a structural defect, even if every fact is still present.

**Acting on reports.** Record each report and your response in `./draft/check.md`. Fix structural problems at the responsible step (see the rollback map in [verification-guide.md](./references/verification-guide.md)), then have the reader read the revised file again. Repeat until the reader's summary matches the overview and the remaining notes are minor or matters of taste. Do not stop just to save effort while a structural problem remains, and do not keep iterating once the reports no longer surface anything structural.

## Structural verification

Verify the finished draft against all seven checks below (templates and the rollback map live in [verification-guide.md](./references/verification-guide.md)). When any check fails, return to the responsible step rather than patching surface wording.

1. **Skim test**: Extract only the overview and every paragraph's topic sentence. Confirm that reading them alone conveys the conclusion and logical flow.
2. **Topic test**: Name the single topic of each paragraph and check sentence order. Confirm that no paragraph mixes two topics and no supporting detail precedes its topic sentence.
3. **Transition test**: Explain the logical link between every pair of adjacent paragraphs without filler transitions. Confirm that every link reflects sound topic order and assignment.
4. **Known-to-new test**: Inspect the opening of each sentence. Confirm that sentences start with known information rather than abrupt new concepts or unfamiliar proper nouns.
5. **Emphasis test**: Inspect the end of each sentence and each paragraph. Confirm that the unit's most important point sits in the emphasis position.
6. **Granularity test**: List all topic sentences in a table and check **correspondence** (1-to-1 coverage with overview items), **uniformity** (no outlier that is overly concrete or overly abstract), and **support balance** (no prose-only paragraph with far too many or too few supporting sentences; treat a table, list, or figure as part of a paragraph's support).
7. **Tree reconstruction test**: Rebuild the tree diagram from the finished text and compare it with the Step 2 outline. Confirm there are no isolated supporting sentences, no unsupported topic sentences, no sharply unbalanced sibling branches, and that any carry-over chain rejoins the main tree.

Write the results of the seven checks to `./draft/check.md` alongside the reader reports.

## Delivering the result

Return only the finished document. The outline, topic sentences, reader reports, and check results stay in `./draft/`; do not append notes about the method, the steps you followed, or the files you created to the document itself. Mention them separately only if the user asks.

## Completion criteria

Finish only when all of the following hold:

- `./draft/outline.md`, `topics.md`, `draft.md`, and `check.md` exist and reflect the final text.
- The reader's mental model, scope, and overview paragraph are settled.
- The latest reader review's summary matches the overview, and no structural issue from it remains open.
- When revising, the rewrite's main point and claim hierarchy match the original's (or the user's stated choice, or the assumption recorded in `check.md`).
- The overview and topic sentences alone carry the conclusion and logical flow.
- Every paragraph has one topic, a valid topic sentence, and What/Why/How support (in prose, or via a table, list, or figure with prose limited to interpretation, causality, or exceptions) in one consistent order.
- Adjacent transitions are clear, and peer paragraphs share direction, granularity, and internal order.
- Sentences and paragraphs move from known to new with key points in emphasis positions.
- All seven structural checks pass.
