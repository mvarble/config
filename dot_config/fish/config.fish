# clear the greeting
set fish_greeting

# update PATH
fish_add_path /home/mvarble/.cargo/bin
fish_add_path /home/mvarble/.local/bin
fish_add_path /home/mvarble/.local/share/pnpm/bin
fish_add_path /home/mvarble/.pixi/bin
fish_add_path /home/mvarble/.local/share/commands

# set editor to neovim and alias
set -x EDITOR nvim
alias oldvim=/bin/vi
alias vim=nvim
alias vi=nvim

# plugins
fundle plugin danhper/fish-ssh-agent
fundle plugin edc/bass
fundle init

# colors: everything uses the terminal's 16 ANSI colors (defined in
# Alacritty), so no per-app themes. fish's "default" theme is ANSI-only.
fish_config theme choose default
set -gx LS_COLORS ''
set -gx COLORFGBG '0;15' # light-background hint for CLIs
set -gx BAT_THEME ansi
set -gx FZF_DEFAULT_OPTS '--color=16'

# pnpm
set -gx PNPM_HOME "/home/mvarble/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
