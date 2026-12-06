# dotfiles

Arch + Hyprland setup, managed with [GNU Stow](https://www.gnu.org/software/stow/).
Every top-level folder is one stow package that mirrors `$HOME`.

## Install

Clone into your home folder and stow everything:

    git clone https://github.com/mhjdemmers/dotfiles ~/dotfiles
    cd ~/dotfiles
    theme/.local/bin/theme rose-pine   # generate the colour files first (see Themes)
    stow */

Stow refuses to overwrite existing files. If Hyprland already generated a default
`~/.config/hypr/hyprland.lua` on first launch, delete it before stowing.

oh-my-zsh is not vendored here; install it from https://ohmyz.sh first, then delete the
`~/.zshrc` its installer writes and re-run `stow zsh`.

Put machine-specific shell stuff in `~/.zshrc.local` (not tracked).

## Packages

Hyprland stack: `hyprland hyprlock hypridle hyprpaper hyprshot waybar rofi waypaper swaync`
`brightnessctl playerctl wireplumber xdg-desktop-portal-gtk` and `rose-pine-hyprcursor` (AUR).

Terminal and tools: `ghostty zsh tmux zellij neovim yazi lazygit fzf fd ripgrep eza zoxide`
`keychain fastfetch helix mise`.

Fonts: `ttf-jetbrains-mono-nerd`. All waybar icons come from this font, so no Font Awesome is needed.

## Themes

All colours come from one file per scheme in `system/themes/` (`rose-pine.toml`,
`kanagawabones.toml`). The `theme` command turns the scheme into each app's colour file
and reloads what it can:

    stow --no-folding theme
    theme                  # list schemes, * marks the current one
    theme kanagawabones    # switch
    theme rose-pine --login   # also update the login screen (sudo)

Ghostty needs Ctrl+Shift+, and Neovim a restart; the rest switches live.

The generated files are not tracked (see `.gitignore`), so on a fresh install run
`theme <scheme>` before stowing hyprland, hyprlock, waybar, rofi, swaync, ghostty and nvim.
Edit the templates (`waybar/config.in`, `swaync/style.css.in`, `system/sddm/theme.conf.in`),
not the files generated from them.

A new scheme is a copy of an existing `.toml` with new colours. Optional `[apps]` entries
use an app's own theme instead of the generated colours: `nvim` (a colorscheme, plugin
installed in `nvim/lua/colorscheme.lua`), `ghostty` (`ghostty +list-themes`) and
`vicinae` (a built-in Vicinae theme).

## Login screen

SDDM with the [SilentSDDM](https://github.com/uiriansan/SilentSDDM) theme in the current scheme's colors.
`system/` is not a stow package (its files go to `/etc` and `/usr/share`); install it with:

    yay -S sddm-silent-theme
    ~/dotfiles/system/sddm/install.sh

`install.sh` needs `system/sddm/theme.conf`, so run `theme <scheme>` first (see Themes).
Re-run it after a `sddm-silent-theme` update, or to change the login wallpaper
(`install.sh path/to/image`).

## Launcher

[Vicinae](https://github.com/vicinaehq/vicinae) on Super+Space, set up like Flow Launcher:
apps, calculator and power commands without a keyword, web search keywords (`g`, `yt`, `gh`, `so`,
`wiki`, `cl`, ...) and Google as the fallback when nothing matches.

    yay -S vicinae-bin
    mkdir -p ~/.local/share/vicinae/shortcuts
    cp ~/dotfiles/system/vicinae/shortcuts.json ~/.local/share/vicinae/shortcuts/
    stow --no-folding vicinae
    systemctl --user enable --now vicinae

The search engines (`system/vicinae/shortcuts.json`) are copied instead of stowed, because
Vicinae updates usage counts in that file every time you use one. Their keywords live in
`settings.json`.

## SSH agent

One ssh-agent for the whole session, so GUI apps (Obsidian's git sync) can use the SSH key too.
The first app that needs the key after login asks for the passphrase once: terminals in the
terminal, GUI apps in rofi (`ssh-askpass-rofi`).

    stow uwsm
    stow --no-folding askpass systemd
    systemctl --user daemon-reload
    systemctl --user enable --now ssh-agent.service

Add `AddKeysToAgent yes` to `~/.ssh/config` so the key stays in the agent after the first use.

## Notes

- `hyprland.lua` uses the Lua config format (Hyprland 0.55+).
- The desktop (hyprpaper) and lock screen (hyprlock) both use `~/.cache/current_wallpaper`,
  which waypaper writes when you pick a wallpaper. Pick one once after installing.
- `hypridle.conf` targets the ThinkPad keyboard backlight (`tpacpi::kbd_backlight`).
  Check the name on other laptops with `brightnessctl -l`.
