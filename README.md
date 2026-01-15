# Terminal Settings

Hugo_lyu's terminal configuration repository. Contains optimized settings for zsh, neovim, vim, git, and fish.

## Preview

![Terminal Preview](0115_1714.png)

## Directory Structure

```
terminal-setting/
├── zsh/           # Zsh configuration
│   ├── .zshrc
│   ├── .zshenv
│   └── starship.toml
├── nvim/          # Neovim configuration
│   ├── init.lua
│   └── lua/
│       └── plugins/
│           ├── material.lua
│           ├── monokai.lua
│           ├── markdown-preview.lua
│           ├── bufferline.lua
│           ├── search.lua
│           ├── ui.lua
│           └── nvim-tree.lua
├── vim/           # Vim configuration
│   ├── .vimrc
│   └── dracula/   # Dracula theme
├── git/           # Git configuration
│   └── .gitconfig
├── fish/          # Fish configuration
│   └── config.fish
├── docs/          # Documentation
└── install.sh     # Installation script
```

## Features

### Zsh
- **Plugins**: zsh-autosuggestions, fzf integration
- **Prompt**: Starship with custom theme
- **Aliases**: Custom ls aliases with color coding
- **Research-friendly**: lsr function for colorized directory listings

### Neovim
- **Plugin Manager**: lazy.nvim
- **Theme**: Material (with Monokai Pro as alternative)
- **Plugins**:
  - nvim-tree.lua (file explorer)
  - telescope.nvim (fuzzy finder)
  - bufferline.nvim (tab line)
  - lualine.nvim (status line)
  - indent-blankline.nvim
  - grug-far.nvim
  - markdown-preview.nvim

### Vim
- **Theme**: Dracula
- **Features**: Line numbers, relative numbers, cursorline, syntax highlighting

### Git
- **LFS support**: Enabled
- **User**: Hugo_lyu
- **HTTP buffer**: 20MB

## Installation

```bash
# Clone this repository
git clone https://github.com/Hugolyu/terminal-setting.git
cd terminal-setting

# Run installation script
chmod +x install.sh
./install.sh
```

Or manually:

```bash
# Backup existing configurations
mv ~/.zshrc ~/.zshrc.backup
mv ~/.config/nvim ~/.config/nvim.backup
# ... etc

# Create symlinks or copy files
ln -s ~/path/to/terminal-setting/zsh/.zshrc ~/.zshrc
# ... etc
```

### OpenCode One-Click Install

For OpenCode users, simply ask the AI to install:

```
Please install terminal settings from https://github.com/Hugolyu/terminal-setting
```

The AI will:
1. Run the `install.sh` script
2. Backup existing configurations
3. Symlink all configuration files to their proper locations
4. Restart your terminal automatically

## Requirements

### macOS
- Homebrew
- zsh 5.0+
- neovim 0.8+
- starship
- fzf
- zsh-autosuggestions
- lazy.nvim dependencies

### Optional
- Anaconda/Miniconda/Mamba
- Bun
- R
- Git LFS

## Customization

### Modify Starship Prompt
Edit `zsh/starship.toml` to customize the prompt format.

### Add Neovim Plugins
Add new plugin specifications in `nvim/lua/plugins/` directory.

### Change Vim Theme
The Dracula theme is included in `vim/dracula/`. To use a different theme, modify `vim/.vimrc`.

## Notes

- API keys and sensitive information have been removed from the configuration files
- Environment-specific paths (e.g., `/Users/lyu/`) may need to be adjusted for your system
- Some features like conda/mamba initialization require the respective tools to be installed

## License

MIT License - Feel free to use and modify for your own setup.
