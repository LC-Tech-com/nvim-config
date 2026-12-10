# Personal Neovim setup for Ubuntu

Designed for Neovim 0.11+ and Lua configuration. It uses lazy.nvim to manage plugins.

## Install

1. Back up any existing configuration first.
2. Install prerequisites:
   ```bash
   sudo apt update
   sudo apt install git ripgrep xclip
   ```
   `ripgrep` enables Telescope live-grep. `xclip` helps clipboard integration in X11 sessions; Wayland setups may use `wl-clipboard` instead.
3. Copy this folder's contents into `~/.config/nvim/`:
   ```bash
   mkdir -p ~/.config/nvim
   cp -a /path/to/nvim-ubuntu-config/. ~/.config/nvim/
   ```
   Replace `/path/to/nvim-ubuntu-config` with the actual extracted folder path.
4. Start Neovim:
   ```bash
   nvim
   ```
   The first launch bootstraps lazy.nvim and installs the declared plugins. Internet access and Git are required.
5. In Neovim, run:
   ```vim
   :checkhealth
   ```
   and optionally:
   ```vim
   :Lazy
   ```

## Main shortcuts

Leader key: `Space`.

- `Space w` save
- `Space q` quit current window
- `Space Q` quit all
- `Space e` toggle file explorer
- `Space E` reveal current file in explorer
- `Space ff` find files
- `Space fg` search project text (requires ripgrep)
- `Space fb` open buffers
- `Space fr` recent files
- `Space r` reload `init.lua`
- `Space ?` show keymaps (which-key)
- `Ctrl+h/j/k/l` move between split windows
- `n` / `N` next/previous search result, centered
- `Ctrl+d` / `Ctrl+u` half-screen scroll, centered
- Visual mode `J` / `K` move selected lines down/up

## Notes

- These are user mappings, not all default Neovim shortcuts.
- `:Lazy sync` updates/synchronizes plugin installations.
- This starter config does not install language servers, formatters, debuggers, or language-specific plugins yet.
- Review the files before copying them into a machine that already has a personal setup.
