---
name: tmux-workflow
description: Use when running inside tmux ($TMUX is set) and the user wants to run or see commands, start dev servers/watchers/builds/log tails, open TUIs (vim, lazygit, htop, REPLs), or when you need to read another tmux pane for context. Runs user-facing work in live panes/windows the user can take over.
---

# tmux workflow

Run user-facing work in real tmux panes and windows the user can see and take over.
Keep internal work (file reads, searches, checks) in your own hidden shell.

## 1. Detect context (once per task, reuse the result)

```sh
echo "${TMUX:-}"                       # empty → not in tmux: stop, ignore this skill
echo "$TMUX_PANE"                      # your own pane id, e.g. %3
tmux display-message -p -t "$TMUX_PANE" '#{session_id} #{window_id} #{pane_width} #{pane_height} #{window_panes}'
tmux show-options -gv default-shell    # shell that new panes/windows will run
```

Fallback for your pane id: `tmux display-message -p '#{pane_id}'`.

### Shell in the target pane

- New panes/windows run `default-shell`. For an existing pane, check
  `tmux display-message -p -t <pane> '#{pane_current_command}'`.
- Write every command you type into a pane in **that** shell's syntax. Your hidden
  shell may differ.
- For complex logic in a non-POSIX shell, use `bash -c '...'` or a script file.

**fish gotchas** (if the shell is fish):

| Avoid (bash)            | Use (fish)                                |
| ----------------------- | ----------------------------------------- |
| `export X=1`            | `set -x X 1`                              |
| `X=1 cmd` (old fish)    | `env X=1 cmd`                             |
| `cmd1 && cmd2`          | `cmd1; and cmd2` (`&&` ok in fish ≥ 3.0)  |
| `$(cmd)` (fish < 3.4)   | `(cmd)`                                   |
| heredocs `<<EOF`        | `printf '...\n'` or a script file         |
| `[[ ... ]]`, `for ...; do` | `test ...`, `for x in ...; ...; end`   |

## 2. Tools: MCP first, CLI for gaps and fallback

Prefer the tmux MCP tools (`tools.tmux[...]` via `execute`) when available.
Use raw `tmux` through the shell for things MCP can't do, and say so in one short line.
If the MCP server is unavailable, use the CLI equivalents for everything.

| Need                     | MCP tool                                   | CLI equivalent                                                                     |
| ------------------------ | ------------------------------------------ | ---------------------------------------------------------------------------------- |
| Split next to you        | `split-pane` (`horizontal` = side by side) | `tmux split-window -d -h -l 45% -t <pane> -P -F '#{pane_id}'` (`-v` top/bottom)    |
| New window               | `create-window`                            | `tmux new-window -d -n <name> -t <session> -P -F '#{window_id} #{pane_id}'`        |
| Type a command           | `execute-command` + `rawMode: true`        | `tmux send-keys -t <pane> -l -- '<cmd>'` then `tmux send-keys -t <pane> Enter`     |
| Send keys (TUI)          | `execute-command` + `noEnter: true`        | `tmux send-keys -t <pane> Down` / `Escape` / `C-c` (no Enter)                      |
| Read output              | `capture-pane` (`lines: "200"`)            | `tmux capture-pane -p -J -t <pane> -S -200`                                        |
| Find things              | `list-sessions/windows/panes`, `find-session` | `tmux list-panes -a -F '#{pane_id} #{window_name} #{pane_title} #{pane_current_command}'` |
| Clean up                 | `kill-pane`, `kill-window`                 | `tmux kill-pane -t <pane>`, `tmux kill-window -t <window>`                         |
| CLI-only gaps            | —                                          | `display-message`, `select-pane`, `select-window`, `rename-window`, `resize-pane`, `set-option` |

Always use `rawMode: true` with `execute-command` so no wrapper markers clutter the
user's shell. CLI `-d` creates panes/windows without stealing focus.

## 3. Naming and tracking

- Name panes/windows after the task, short and plain: `lazygit`, `dev-server`,
  `fastfetch`, `tests`. No agent prefix.
- Window: `tmux rename-window -t <window> <name>` (or the name in `create-window`).
- Pane: `tmux select-pane -t <pane> -T <name>`.
- Tag everything you create, so you can tell it apart from the user's own panes:
  `tmux set-option -p -t <pane> @agent-created 1`
  (find them with `tmux list-panes -a -f '#{@agent-created}' -F '#{pane_id} #{pane_title}'`).
- Remember the ids you created in this conversation and reuse them.

## 4. Live work pane: user-facing commands

When the user asks to run or show something ("print hello and show fastfetch"), don't
run it in your hidden shell and paste output. Instead:

1. **Reuse first.** If you already have a work pane/window for this task, use it.
2. **Otherwise choose a location** (cells are ~2:1 tall:wide):
   - `pane_width >= 160` and `window_panes < 3` → split **horizontal**, size ~45.
   - else `pane_height >= 40` and `window_panes < 3` → split **vertical**, size ~40.
   - else → new window named after the task.
   - Borderline, or preference unclear (reuse vs new, split vs window)? Ask with the
     question tool, recommended option first.
3. **Name and tag it** (section 3).
4. **Wait for the prompt** before typing: `capture-pane` until a prompt appears
   (≈1s). Typing too early echoes the command twice.
5. **Run steps in order, visibly**: one logical step per call (`echo 'hello'`, then
   `fastfetch`) so the pane reads like a normal session.
6. **Verify** with `capture-pane` after each step; for slow commands poll until the
   prompt returns. Report errors in chat and fix them in the same pane.
7. **Leave it live**: never `exit`, never end in a pager the user must quit, never kill it.
8. **Return focus**: MCP `split-pane` steals focus; run `tmux select-pane -t $TMUX_PANE`
   unless the user wanted to move there. Tell them where it is, e.g.
   "Running in pane `%4` (right, `fastfetch`). Switch with `prefix + →`."
9. **Summarise** key result lines in chat, not the whole dump.

## 5. Long-running processes → dedicated window

Dev servers, watchers, builds, test suites, log tails:

- Look for an existing window with the same name first (`list-windows`); reuse it.
- Otherwise create a window named after the purpose (`dev-server`, `tests`, `logs`)
  and start the process with `execute-command` (`rawMode: true`).
- Don't switch the user to it. Monitor with `capture-pane`; report status, URL/port
  and errors in chat.
- To restart: send `C-c` (`noEnter: true`), wait for the prompt, re-run.

## 6. Interactive TUIs → new window

vim/nvim, lazygit, htop/btop, REPLs, `less`:

- Open in a new window named after the tool (`lazygit`, `btop`, `python`) and tell
  the user its name.
- To drive it: `execute-command` with `noEnter: true` for keys (`Down`, `Escape`,
  `Tab`, `C-c`, text), then `capture-pane` to see the screen.
- Never run TUIs in your hidden shell; they hang.

## 7. Reading the user's panes

- You may proactively `capture-pane` (~200 lines) the user's panes for context: when
  debugging, when they mention "the error", "my server", "the other pane", or when a
  process you started may have failed. Locate with `list-windows` / `list-panes`.
- Read-only by default: never type into a pane you didn't create unless asked.
- Once the user has started typing in a pane you created, treat it as theirs and ask
  before typing there again.

## 8. Cleanup

- Live work panes (section 4) belong to the user: never close them.
- Kill only panes/windows you created for throwaway internal steps, after capturing
  their output.
- Keep servers, watchers and TUIs running.
- At the end of the task list what's open, e.g.
  `dev-server (window @5) – npm run dev, port 3000`.
- Never kill panes, windows or sessions you didn't create.
