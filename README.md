# dots

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/).

[WezTerm](https://wezterm.org/) as the terminal: Lua config, Catppuccin Mocha, and a `Ctrl+A` leader with tmux-style pane splits and navigation. [Neovim](https://neovim.io/) for editing via [lazy.nvim](https://github.com/folke/lazy.nvim). [oh-my-posh](https://ohmyposh.dev/) for the prompt.

zsh with [antidote](https://github.com/mattmc3/antidote) for plugins and [fzf](https://github.com/junegunn/fzf) for fuzzy everything: `Ctrl+R` for history, tab for file and directory completion. Packages via [Homebrew](https://brew.sh/), applied automatically when the Brewfile changes.

The prompt includes an optional Approov role badge from [devenney/approov-prompt](https://github.com/devenney/approov-prompt). Renders nothing when `APPROOV_ROLE` is unset.

## Prerequisites

1. [GitHub SSH](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
2. [GitHub GPG](https://docs.github.com/en/authentication/managing-commit-signature-verification/generating-a-new-gpg-key)

## Apply

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$HOME/.local/bin"
export PATH="$HOME/.local/bin:$PATH"
chezmoi init devenney/dots --apply
chsh -s "$(which zsh)"
```
