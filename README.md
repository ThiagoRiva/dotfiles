# Dotfiles

My personal dotfiles for WSL Ubuntu configuration.

## What's Included

- **bashrc** - Bash configuration with:
  - Starship prompt integration
  - HSTR (bash history search) configuration
  - Custom aliases (`ll`, `la`, `l`, `hh`)
  - OpenCode CLI setup
  - Color support for ls, grep, etc.

- **profile** - Login shell configuration

- **.config/starship.toml** - Starship prompt configuration with:
  - Catppuccin Mocha color palette
  - Git branch and status display
  - Language version indicators (Node.js, Python, Rust, Go, etc.)
  - Docker context display
  - Custom OS icons

## Prerequisites

Before installing, make sure you have:

```bash
# Starship prompt
curl -sS https://starship.rs/install.sh | sh

# HSTR (optional, for enhanced bash history)
sudo apt install hstr

# Bun runtime (optional)
curl -fsSL https://bun.sh/install | bash
```

## Installation

### Fresh Setup

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles

# Run the install script
cd ~/dotfiles
chmod +x install.sh
./install.sh

# Reload your shell
source ~/.bashrc
```

### Quick Install (One-liner)

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles && cd ~/dotfiles && chmod +x install.sh && ./install.sh && source ~/.bashrc
```

## Structure

```
dotfiles/
├── README.md
├── install.sh          # Installation script (creates symlinks)
├── bashrc              # -> ~/.bashrc
├── profile             # -> ~/.profile
└── .config/
    └── starship.toml   # -> ~/.config/starship.toml
```

## Adding New Dotfiles

1. Copy the file to the `dotfiles` directory
2. Add the mapping to `install.sh`:
   ```bash
   # For home directory files
   FILES["filename"]="$HOME/.filename"
   
   # For .config files
   CONFIG_FILES[".config/app/config"]="$HOME/.config/app/config"
   ```
3. Run `./install.sh` to create the symlink

## Backup

The install script automatically backs up existing files to `~/.dotfiles_backup/` before creating symlinks.

## License

MIT
