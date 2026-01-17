# Terminal Settings

Hugo_lyu's terminal configuration repository. Contains optimized settings for macOS development environment.

## Preview

![Terminal Preview](0115_1714.png)

## Directory Structure

```
terminal-setting/
├── zsh/              # Zsh configuration
│   ├── .zshrc        # Main shell config with zinit plugins
│   ├── .zshenv       # PATH and API keys
│   └── .zprofile     # Homebrew and mirror config
├── git/              # Git configuration
│   └── .gitconfig    # Git aliases and settings
├── fastfetch/        # System info display
│   └── config.jsonc  # Fastfetch configuration
├── nvim/             # Neovim configuration (see nvim-config repo)
├── vim/              # Vim configuration
├── fish/             # Fish configuration
└── install.sh        # Installation script
```

## Features

### Zsh

- **Plugin Manager**: [zinit](https://github.com/zdharma-continuum/zinit) with Turbo mode
- **Plugins**:
  - `zsh-users/zsh-syntax-highlighting` - Syntax highlighting
  - `zsh-users/zsh-autosuggestions` - Command suggestions
  - `zsh-users/zsh-completions` - Enhanced completions
  - `Aloxaf/fzf-tab` - FZF-based tab completion
- **Prompt**: Starship with OneDark theme
- **Completions**: FZF key-bindings, Bun completions
- **Aliases**: Custom ls aliases with color coding
- **Research-friendly**: `lsr()` function for colorized directory listings

### Git

- **LFS support**: Enabled
- **User**: Hugo_lyu
- **Aliases**:
  - `co` - checkout
  - `br` - branch
  - `st` - status
  - `lg` - log with graph
  - `last` - show last commit
- **Performance**: `pull.rebase=false`, `fetch.prune=true`

### Fastfetch

- Custom ASCII logo
- CPU temperature display
- Memory usage (MiB)
- Disk usage (root + home)

## Installation

### Automated

```bash
# Clone this repository
git clone https://github.com/Hugolyu/terminal-setting.git
cd terminal-setting

# Run installation script
chmod +x install.sh
./install.sh
```

### Manual

```bash
# Backup existing configurations
mv ~/.zshrc ~/.zshrc.backup
mv ~/.zshenv ~/.zshenv.backup
mv ~/.zprofile ~/.zprofile.backup
mv ~/.gitconfig ~/.gitconfig.backup

# Create symlinks or copy files
ln -s ~/path/to/terminal-setting/zsh/.zshrc ~/.zshrc
ln -s ~/path/to/terminal-setting/zsh/.zshenv ~/.zshenv
ln -s ~/path/to/terminal-setting/zsh/.zprofile ~/.zprofile
ln -s ~/path/to/terminal-setting/git/.gitconfig ~/.gitconfig
```

### OpenCode One-Click Install

For OpenCode users, simply ask:

```
Please install terminal settings from https://github.com/Hugolyu/terminal-setting
```

The AI will run the install script and set up all configurations.

## Requirements

### macOS

- Homebrew
- zsh 5.0+
- Neovim 0.8+
- Starship
- fzf
- zinit

### Optional

- Miniforge3 (Conda/Mamba)
- Bun
- R
- Git LFS

## Plugin Management

### Update All Plugins

```bash
# Update zinit plugins
zinit update

# Update zinit itself
zinit self-update

# Update Homebrew packages
brew update && brew upgrade
```

### Add New zinit Plugin

Edit `~/.zshrc` and add:

```zsh
zi wait'1' for username/plugin-name
```

## Customization

### Modify Starship Prompt

Edit `zsh/starship.toml` to customize the prompt format.

### Modify PATH

Edit `zsh/.zshenv` to add/remove paths.

### Add Git Alias

Edit `git/.gitconfig` under `[alias]` section.

## Notes

- API keys are included for personal use (replace with your own)
- Environment-specific paths (e.g., `/Users/lyu/`) may need adjustment
- Zinit plugins are loaded with Turbo mode for faster startup
- Homebrew is prioritized in PATH to override system tools

## Related Repositories

- [nvim-config](https://github.com/Hugolyu/nvim-config) - Neovim configuration

## License

MIT License - Feel free to use and modify for your own setup.
