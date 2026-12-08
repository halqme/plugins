# unstuck

Agent skills that keep writing and code changes from getting stuck.

## Writing

| Skill                                                          | Purpose                                                                                                        |
| -------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| [`cognitive-rhythm-writing`](skills/cognitive-rhythm-writing/) | Improve the progression of explanatory long-form prose without manufacturing drama.                            |
| [`natural-japanese-writing`](skills/natural-japanese-writing/) | Draft or revise natural Japanese for the reader and context, preserving meaning and intentional style.         |
| [`paragraph-writing`](skills/paragraph-writing/)               | Write clear, logical prose from scratch using paragraph writing, from tree outline to structural verification. |
| [`shape-actionable-output`](skills/shape-actionable-output/)   | Present multi-step work and guidance so the next action is clear.                                              |

`natural-japanese-writing` includes `references/` for supporting material.

## Code changes

| Skill                                          | Purpose                                                                      |
| ---------------------------------------------- | ---------------------------------------------------------------------------- |
| [`place-knowledges`](skills/place-knowledges/) | Decide where knowledge from a change belongs before editing artifacts.       |
| [`test-design`](skills/test-design/)           | Design and review tests around observable behavior and important boundaries. |
| [`better-commit`](skills/better-commit/)       | Draft commit messages that explain a change's purpose and rationale.         |

## Install

```sh
/plugin marketplace add halqme/plugins
/plugin install unstuck@halqme
```

See the [repository README](../../README.md) for other clients.

## Provenance and license

`paragraph-writing` adapts Yasumi Kurashima's paragraph-writing method for coding agents. The other skills were extracted from [my personal Pi extensions packages](https://github.com/halqme/pi-kit/tree/v1). The `natural-japanese-writing` references list additional sources. Licensed under the [MIT License](LICENSE).
