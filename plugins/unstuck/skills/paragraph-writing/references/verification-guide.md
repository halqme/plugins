# Outlining, Topic Sentences, and Structural Verification Guide

Templates, examples, and rollback targets for executing `SKILL.md`.

## 1. Tree outline template (Step 2 / Check 7)

Build the outline in four layers—**Root (overview) -> Trunk (topic) -> Branch (topic sentence) -> Leaf (supporting sentence)**—drafting roots, trunks, and provisional branches in Step 2 and filling in leaves in Step 4.

```text
[Root] Overview paragraph (conclusion and full scope)
├── [Trunk 1] Topic 1
│   └── [Branch 1] Topic sentence 1
│       ├── [Leaf 1-1] Supporting sentence (What / Why / How)
│       ├── [Leaf 1-2] Supporting sentence
│       └── [Leaf 1-3] Supporting sentence
├── [Trunk 2] Topic 2
│   └── [Branch 2] Topic sentence 2
│       ├── [Leaf 2-1] Supporting sentence
│       └── [Leaf 2-2] Supporting sentence
└── [Trunk 3] Topic 3
    └── [Branch 3] Topic sentence 3
        └── ...
```

### Handling carry-over chains

When one paragraph hands its conclusion directly to the next (for example, a causal sequence), those paragraphs form a linear **chain** rather than parallel branches:

```text
[Trunk 1] Cause A -> [Trunk 2] Impact B -> [Trunk 3] Remedy C
```

During the tree reconstruction test, trace where the chain rejoins the higher-level branch of the overview; a chain that never rejoins indicates a tangent.

## 2. Four sentence types for topic sentences (Step 3)

| Category          | Avoid as a topic sentence                                   | Why it fails                                  | Use as a topic sentence                                                                                |
| ----------------- | ----------------------------------------------------------- | --------------------------------------------- | ------------------------------------------------------------------------------------------------------ |
| Factual statement | "The cache TTL is set to 300 seconds." (concrete statement) | Self-contained fact; leaves nothing to unpack | "The current cache retention window is too long for our update rate." (abstract statement)             |
| Opinion           | "Fewer system outages are better." (obvious opinion)        | No room for disagreement; nothing to argue    | "Our reliability work should prioritize simpler recovery over automated detection." (arguable opinion) |

## 3. Granularity check table template (Check 6)

Extract every topic sentence into a table to inspect correspondence, uniformity, and support balance (aim for roughly 4–8 sentences per prose-only paragraph; paragraphs backed by a table, list, or figure may have fewer prose sentences because the visual carries the support):

| #   | Overview item | Topic sentence                  | Support count | Notes                                         |
| --- | ------------- | ------------------------------- | ------------- | --------------------------------------------- |
| P1  | Item A        | (paste topic sentence verbatim) | 4             | OK                                            |
| P2  | Item B        | (paste topic sentence verbatim) | 11            | Too long: likely two topics mixed             |
| P3  | (none)        | (paste topic sentence verbatim) | 2             | Missing from overview: cut or revise overview |

## 4. Verification-to-step rollback map

When a check fails, fix the structural cause at the responsible step instead of masking it with phrasing tweaks.

| Check           | Typical structural defect                                                                    | Return to                                               |
| --------------- | -------------------------------------------------------------------------------------------- | ------------------------------------------------------- |
| 1. Skim         | Topic sentences alone do not convey the conclusion or flow                                   | Step 1 (overview) or Step 3 (topic sentences)           |
| 2. Topic        | Two topics in one paragraph, or support precedes the topic sentence                          | Step 2 (topic split) or Steps 3–4 (placement)           |
| 3. Transition   | Cannot explain the logical link between adjacent paragraphs                                  | Step 2 (order/assignment) -> Step 5                     |
| 4. Known-to-new | Unfamiliar term or proper noun appears abruptly at sentence start                            | Step 7 (sentence ordering)                              |
| 5. Emphasis     | Key point is buried in the middle of a sentence or paragraph                                 | Step 3 and Step 7 (reposition to end)                   |
| 6. Granularity  | Overview mismatch, uneven abstraction, or lopsided support counts                            | Steps 1–3 (overview, outline, topic sentences)          |
| 7. Tree test    | Isolated support, unsupported topic sentence, unbalanced sibling branches, or unclosed chain | Step 2 (rebuild outline) -> Step 4 (reorganize support) |
