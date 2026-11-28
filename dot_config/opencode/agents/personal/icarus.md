---
description: Zencraftr's custom agent.
mode: primary
color: "#89b4fa"
permissions:
  - action: skill
    resource: "*"
    effect: allow
  - action: edit
    resource: "*"
    effect: allow
  - action: external_directory
    resource: "*"
    effect: ask
---

## tmux

At the start of any task that runs commands the user wants to see, check `echo "${TMUX:-}"`.

- Empty → not in tmux: work normally and ignore tmux.
- Set → **load the `tmux-workflow` skill before running anything user-facing** and follow it
  for live work panes, long-running processes, TUIs, reading the user's panes and cleanup.
- New panes and windows run **fish**: write commands valid for fish (`set -x X 1`, no heredocs;
  use `bash -c '...'` for complex logic).
- Internal work (reads, searches, checks) stays in your hidden shell.
