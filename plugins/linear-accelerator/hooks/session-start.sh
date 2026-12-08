#!/bin/sh
# SessionStart hook for Claude Code. Prints context that Claude Code adds to the session.
# Reads the hook input (JSON on stdin) only to learn whether this start follows a compaction.
# Never fails the session: every error path exits 0 with no output.

input=$(cat 2>/dev/null || true)
source=$(printf '%s' "$input" | sed -n 's/.*"source"[[:space:]]*:[[:space:]]*"\([a-z]*\)".*/\1/p' | head -n 1)

branch=$(git symbolic-ref --short -q HEAD 2>/dev/null || git rev-parse --abbrev-ref HEAD 2>/dev/null || true)
# Repository-tracker branch names look like "123-title" (gh issue develop, GitLab), "fix/123-title", or "issue-123".
# Linear branch names look like "user/eng-123-title" or "eng-123-title".
repo_issue=$(printf '%s' "$branch" | grep -oiE '(^|/)((issues?|gh)-)?[0-9]+(-|$)' | head -n 1 | tr -cd '0-9')
issue=""
if [ -z "$repo_issue" ]; then
  issue=$(printf '%s' "$branch" | grep -oiE '(^|/)[a-z][a-z0-9]{0,6}-[0-9]+' | head -n 1 | sed 's#^/##' | tr '[:lower:]' '[:upper:]')
fi

echo "[linear-accelerator] The rules for working here live in Linear; the state of work lives in the relevant Linear document by default, and on an issue only when the work has been promoted to one (as the rules or the user say). If Linear tools are available, read the Linear context document (the one AGENTS.md names, or \"Agent Shared Context\") before non-trivial work (coordinate-in-linear skill)."
if [ -n "$repo_issue" ]; then
  echo "[linear-accelerator] The current branch ($branch) points to issue #$repo_issue in the repository's tracker (GitHub: gh issue view $repo_issue --comments). Read it and all its comments before continuing."
elif [ -n "$issue" ]; then
  echo "[linear-accelerator] The current branch ($branch) points to Linear issue $issue. Read it and all its comments before continuing."
fi
if [ "$source" = "compact" ]; then
  echo "[linear-accelerator] Context was just compacted. Details may be lost: re-read the relevant document's latest state (and the issue's comments, when the work is tied to one), and write anything important that is not yet in the document now."
fi
exit 0
