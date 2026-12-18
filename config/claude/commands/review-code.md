---
description: Review the changed code and report findings as a numbered list.
allowed-tools:
  - Bash(git diff:*)
  - Bash(git log:*)
  - Bash(git show:*)
  - Bash(git status)
  - Glob
  - Grep
  - Read
---

Review the currently changed code for bugs, issues, performance, errors,
inconsistent style or layout, documentation, etc.

If any findings require verification, please verify them before reporting.

- Do not run tests or linting. Always assume things are green at this point.
- Do not call out valid, functional, or otherwise correct cases. We're looking
  for areas to improve only.
- Do not include previous issues outside of the changes unless they are
  critical.

Output format: report findings exactly once. Do not use the ReportFindings
tool, and do not follow your findings with a recap, summary, or restatement.
Write a plain markdown ordered (numbered) list in your final message, one item
per finding, as `path:line - issue and why it matters`. If there are no
findings, say "No findings." and stop. Do not add anything else before or after
the list.
