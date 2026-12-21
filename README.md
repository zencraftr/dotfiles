# ⚙️ dotfiles

This is a collection of my personal dotfiles, used to achive my desired flowstate.

## 📦 Installation

### ❄️ Nix and Home Manager

1. Install [Nix](https://nixos.org/download/).
2. Install [chezmoi](https://www.chezmoi.io), although this chezmoi installation is temporary, and it only serves the dotfiles in the `~/.config` folder for Home Manager first generation (`chezmoi` is managed by Home Manager).

```sh
nix run nixpkgs#chezmoi -- init --apply $USER
```

> [!WARNING]
> The value of `$USER` needs to match the user defined in [`flake.nix`](dot_config/home-manager/flake.nix)

3. Install [Home Manager](https://nix-community.github.io/home-manager/installation/standalone.html) standalone.

### 💲 Fish shell

Change the default shell to [fish](https://fishshell.com).

```sh
chsh -s "$HOME/.nix-profile/bin/fish"
```

## ✏️ Configuration

1. Add `GITHUB_PAT` as an environment variable to be accessible to different tools, which require to authenticate with GitHub, such as `opencode`, which supports GitHub MCP server.

```fish
set -Ux GITHUB_PAT ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```
