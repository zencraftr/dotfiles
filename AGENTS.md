# Agent Guidelines for Chezmoi Dotfiles

This repository manages a **personal development environment** using [chezmoi](https://github.com/twpayne/chezmoi) (dotfiles), [Home Manager](https://github.com/nix-community/home-manager) (Nix-based user environment), and [Zed](https://zed.dev) (IDE).

## Repository Structure

```
.
├── dot_config/              # User configuration files (chezmoi managed)
│   ├── fish/               # Shell config
│   ├── nix/                # Nix configuration
│   ├── home-manager/       # Home Manager modules
│   ├── opencode/           # OpenCode IDE config
│   └── {tool}/             # Other tool configs
├── dot_vim/                # Vim plugin & config
├── dot_vimrc               # Vim runtime config
├── private_dot_ssh/        # SSH key templates (DO NOT COMMIT KEYS)
└── .gitignore              # Excludes generated files
```

## Key Architecture Facts

### 1. Configuration Pipeline

```
Source Files (dot_config/...)
  ↓ (chezmoi processes)
Target Files (~/.config/...)
  ↓ (home-manager switches)
  ↓ (nix-daemon compiles)
Runtime Environment
```

**Important:** Run `chezmoi apply` to deploy source files to your home directory. Home Manager then compiles Nix modules.

### 2. How Configs Are Loaded

- **Fish shell**: `~/.config/fish/init.fish` sources aliases, variables, starship, zoxide, atuin
- **Home Manager**: `flake.nix` + modules → nix-daemon compiles → user gets environment
- **Zed tasks**: `~/.config/zed/tasks.json` reads from chezmoi source paths

### 3. Dependency Chain

```
nix/nix.conf        ← Flakes enabled
  ↓
home-manager/       ← Packages + modules
  ↓
dot_config/         ← Home Manager sources
```

## Commands to Know

| Task | Command |
|------|---------|
| Apply config | `chezmoi apply --verbose --force` |
| Apply single file | `chezmoi apply --source-path <path>` |
| Home Manager switch | `home-manager switch --flake ~/.config/home-manager/` |
| Update Nix inputs | `nix flake update --flake ~/.config/home-manager/` |
| Zed task (LazyGit) | `alt-g` |

## Environment Setup

### Required (chezmoi applies these)

```bash
chezmoi install  # or: nix profile install
```

### Required for development

```bash
# LMStudio local AI server
# URL configured in opencode.jsonc: http://127.0.0.1:1234/v1
# Start it before using opencode
# (Check /Users/zencraftr/.lmstudio/bin for binary)
```

### Environment variables

- `OPENCODE_ENABLE_EXA=true` (enables `exa` ls alias)
- `GITHUB_PAT` (for GitHub MCP - via GitHub PAT env var)

## Important Constraints

### 1. Never modify files in `private_dot_ssh/`

Only `private_dot_ssh/config` is managed. Keys in `config/` directory are **gitignored**.

### 2. Fish shell requires init

The shell configuration is loaded from `~/.config/fish/init.fish` via:

```fish
source ~/.config/fish/init.fish
```

New files must source themselves or modify existing init.fish.

### 3. Home Manager takes precedence

Home Manager loads `~/.nix-profile/bin` **before** system paths. Ensure commands exist in nix flakes, not just Home Manager.

### 4. OpenCode config uses LMStudio

The `opencode.jsonc` config points to `http://127.0.0.1:1234/v1`. Ensure LMStudio is running before testing OpenCode.

**Permission rules** in `opencode.jsonc`:
- `bash`, `webfetch`, `websearch`: `allow`
- `bash`, `edit`, `write`: `ask`

## Tools & Modules

### CLI Tools (managed in `modules/cli/`)

| Module | Description |
|--------|-------------|
| bat | Syntax highlighting cat/man/diff |
| git | Git config with aliases |
| llm | LMStudio OpenCode integration |
| tmux | Tmux config |
| yazi | File manager |
| util | Utility aliases (cd='z', rm='gomi') |

### Dev Tools (managed in `modules/dev/`)

- `just.nix` — Just command definitions
- `nix.nix` — Nix flakes configuration
- `python.nix` — Python tooling

### IDEs

| Tool | Config |
|------|--------|
| Zed | `dot_config/zed/` |
| LazyGit | `dot_config/lazygit/` |
| IdeaVim | `dot_ideavimrc` |

## Testing

**There are no tests.** This is a configuration repository.

To verify config works:
1. Run `chezmoi apply --verbose`
2. Check `~/.config/` for generated files
3. Run `home-manager switch`
4. Launch each tool (fish, tmux, zed, vim) and verify behavior

## Common Pitfalls

### 1. Modifying Home Manager output instead of source

❌ Edit `~/.nix-profile/...`  
✅ Edit `dot_config/home-manager/modules/...` and rerun `home-manager switch`

### 2. Editing Fish config in wrong location

❌ Edit `~/.config/fish/config.fish`  
✅ Edit `dot_config/fish/` files, then `chezmoi apply`

### 3. Adding packages without flakes

❌ `nix-env -i ...`  
✅ Add to `home-manager/modules/cli/{tool}.nix` or update `flake.nix`

### 4. Shell aliases not loading

Verify `dot_config/fish/init.fish` sources all files:

```fish
source ~/.config/fish/aliases.fish
source ~/.config/fish/variables.fish
```

### 5. Zed tasks not working

Ensure `~/.config/zed/tasks.json` exists and contains valid JSON. Format:

```json
{
  "tasks": [
    {"command": "chezmoi", "args": ["apply"], "save": "all"}
  ]
}
```

## File Type Associations

| Extension | Type |
|-----------|------|
| `*.fish` | shell script |
| `*.nix` | Nix expression |
| `*.jsonc` | JSON (comments allowed) |
| `*.yaml`, `*.yml` | YAML |
| `*.toml` | TOML |
| `*.vim` | Vim script |
| `*.conf`, `*.config` | Generic config |

## Theme Locations

| Tool | Theme File |
|------|------------|
| Fish | `dot_config/fish/themes/Catppuccin Mocha.theme` |
| Tmux | `dot_config/tmux/tmux.theme.conf` |
| Zed | `dot_config/opencode/themes/catppuccin.json` |

## Existing Agents

- `dot_config/opencode/agents/Test.md` — Testing agent for building tests
- `dot_config/opencode/agents/Obsidian.md` — Primary agent for the Obsidian vault in the cwd; loads obsidian skills on demand and self-updates a "Learned conventions" section (edits the deployed file, then `chezmoi re-add`)

## Quick Reference

- `oc` → opencode
- `hm` → home-manager
- `cm` → chezmoi
- `lg` → lazygit
- `yz` → yazi
