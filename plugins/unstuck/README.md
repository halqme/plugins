# unstuck

Agent skills that keep writing and code changes from getting stuck.

## Writing

| Skill                                                          | Purpose                                                                                                                                       |
| -------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- |
| [`paragraph-writing`](skills/paragraph-writing/)               | Co-author or restructure continuous prose by connecting technical communication, cognitive rhythm, and verified domain facts via `topics.md`. |
| [`factual-writing`](skills/factual-writing/)                   | Keep claims grounded in primary sources, direct observations, accurate causal strength, and consistent terminology.                           |
| [`natural-japanese-writing`](skills/natural-japanese-writing/) | Polish or translate Japanese wording, syntax, and register while preserving established facts and structure.                                  |
| [`shape-actionable-output`](skills/shape-actionable-output/)   | Present multi-step work and guidance so the next action is clear.                                                                             |

When combining writing skills, settle structure and cognitive rhythm first with `paragraph-writing` (locking in `topics.md` with the user), then apply `factual-writing` and `natural-japanese-writing` together while drafting body prose rather than as separate post-passes that alter agreed structure.

`factual-writing`, `natural-japanese-writing`, and `paragraph-writing` include `references/` for supporting material.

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
