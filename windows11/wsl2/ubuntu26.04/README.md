# WSL2 Ubuntu 26.04 Bootstrap

This script automates the setup of a development environment on WSL2 Ubuntu 26.04.

## ⚠️ Disclaimer

This script is provided "as is", without warranty of any kind. Use it at your own risk. It's recommended to review the script content before running it in your environment.

## Quick Installation

You can install using either `curl` or `wget`:

Using curl:
```bash
curl -fsSL https://raw.githubusercontent.com/betogrun/dotfiles/main/windows11/wsl2/ubuntu26.04/bootstrap.sh | bash
```

Using wget:
```bash
wget -qO- https://raw.githubusercontent.com/betogrun/dotfiles/main/windows11/wsl2/ubuntu26.04/bootstrap.sh | bash
```

The script can be run again: it skips what is already installed.

## What's Included?

The script will:
- Install essential development tools and utilities, and Neovim from the Ubuntu archive
- Install the Google Cloud CLI with the GKE auth plugin
- Install [mise](https://mise.jdx.dev) and the tools in `.config/mise/config.toml` (codex, devspace, kubectl, lazygit,
  node)
- Install [Claude Code](https://code.claude.com)
- Set up Zsh with Oh My Zsh and Powerlevel10k theme
- Install Tmux plugins with TPM
- Symlink the dotfiles of this folder into `$HOME`

## Symlinked dotfiles

`.gitconfig`, `.gitignore_global`, `.git_template`, `.zshrc`, `.p10k.zsh`, `.tmux.conf`, `.config/nvim` and
`.config/mise/config.toml` are symlinks to this folder, so a change made on the machine (e.g. `mise use -g`) shows up
in `git status` of this repo. A real file that was in the way is kept as `<file>.backup.<timestamp>`.

Settings for one machine only, such as work config or loading secrets, go in `~/.zshrc.local`. The `.zshrc` sources
it last, and it is never committed.

## Neovim

The config in `.config/nvim` is [LazyVim](https://www.lazyvim.org) with:
- the gruvbox light theme;
- [claudecode.nvim](https://github.com/coder/claudecode.nvim) (LazyVim extra `ai.claudecode`) to run Claude Code in a
  side panel. Its proposed edits open as a unified diff that takes 55% of the screen, with the theme's diff colors, and
  the focus goes back to Claude once the diff is accepted or rejected.

Ubuntu 26.04 ships Neovim 0.11, which LazyVim supports (it needs 0.11.2 or later). Plugins install on the first start,
pinned by `lazy-lock.json`.

Claude Code keys: `<leader>ac` toggle the panel, `<leader>af` focus it, `<leader>as` send the selection,
`<leader>aa` / `<leader>ad` accept / reject a diff.

### Windows Terminal

The file and folder icons need a [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts/releases/latest) **v3** font;
the older `MesloLGS NF` from Powerlevel10k shows `?` instead.
1. Download `Meslo.zip`, extract it and install the `MesloLGSNerdFont-*.ttf` files (right click, Install).
2. In Windows Terminal, set the Ubuntu profile's font to `MesloLGS Nerd Font` and its color scheme to `Gruvbox Light`
   (add the scheme first if it is missing, e.g. from [windowsterminalthemes.dev](https://windowsterminalthemes.dev)).

## Post-Installation

After running the script:
1. Restart your terminal or run: `exec zsh`
2. Log in to GitHub and let git use that login: `gh auth login && gh auth setup-git`
3. Log in to Google Cloud: `gcloud auth login`
4. In Docker Desktop, turn on the WSL integration for this distro (Settings > Resources > WSL integration)
5. In PowerShell, let the distro's virtual disk give freed space back to Windows:
   `wsl --manage Ubuntu-26.04 --set-sparse true`

## Manual Installation

If you prefer to review the script before running it:
1. Clone this repository to `~/dotfiles`
2. Review the script content
3. Run it locally:
```bash
./bootstrap.sh
```
