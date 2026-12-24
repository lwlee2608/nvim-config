# My Personal Nvim Configuration

## Description

Based on [NvChad](https://github.com/NvChad/NvChad) with additional plugins:

- Rust, Go, C++, Python LSP
- Github Copilot

## Installation

```bash
cd ~/.config
git clone https://github.com/lwlee2608/nvim-config.git nvim
```

Install the locked nvim version with [bob](https://github.com/MordechaiHadad/bob), and the tree-sitter CLI:

```bash
brew install bob tree-sitter-cli
bob use "$(cat ~/.config/nvim/nvim-version)"
```

Put bob's `nvim-bin` directory first in `PATH`. On macOS, add this to `~/.zshrc`:

```bash
export PATH="$HOME/Library/Application Support/bob/nvim-bin:$PATH"
```

## Update

`nvim-version` locks nvim and `lazy-lock.json` locks the plugins. Update and commit both together:

1. Change `nvim-version`, then run `bob use "$(cat ~/.config/nvim/nvim-version)"`
2. Run `:Lazy update`
3. Open a few files, then commit both files

To roll back, restore both files from git, run the `bob use` command again, then `:Lazy restore`.

## Post Installation

```
:MasonInstall typescript-language-server
:MasonInstall prettier
```

## Reset

Remove the cache for clean install

```
$HOME/.local/share/nvim
```
