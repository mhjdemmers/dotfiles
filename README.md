# dotfiles

Arch + Hyprland setup, managed with [GNU Stow](https://www.gnu.org/software/stow/).
Every top-level folder is one stow package that mirrors `$HOME`.

## Install

Clone into your home folder and stow everything:

    git clone https://github.com/mhjdemmers/dotfiles ~/dotfiles
    cd ~/dotfiles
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

## Login screen

SDDM with the [SilentSDDM](https://github.com/uiriansan/SilentSDDM) theme in Rosé Pine colors.
`system/` is not a stow package (its files go to `/etc` and `/usr/share`); install it with:

    yay -S sddm-silent-theme
    ~/dotfiles/system/sddm/install.sh

Re-run `install.sh` after a `sddm-silent-theme` update, or to change the login wallpaper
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

- `hyprland.lua` uses the Lua config format (Hyprland 0.55+). Colors live in
  `rose-pine.lua`; switch the `require` to `rose-pine-dawn` for the light theme.
- `rose-pine.conf` / `rose-pine-dawn.conf` are still needed: hyprlock reads them.
- The lock screen uses `~/.config/rofi/.current_wallpaper`, which waypaper
  writes when you pick a wallpaper. Pick one once after installing.
- `hypridle.conf` targets the ThinkPad keyboard backlight (`tpacpi::kbd_backlight`).
  Check the name on other laptops with `brightnessctl -l`.
