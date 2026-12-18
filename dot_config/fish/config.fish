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

# colors: most tools use the terminal's 16 ANSI colors (defined in Alacritty).
# fish uses its built-in Catppuccin theme (truecolor, ships with fish 4.x):
# Latte on a light terminal, Mocha on a dark one, going by the background the
# terminal reports. If it reports none, use fish's ANSI-only default theme,
# which suits any terminal.
if status is-interactive
    function __fish_follow_terminal_theme --on-variable fish_terminal_color_theme
        switch "$fish_terminal_color_theme"
            case light dark
                fish_config theme choose catppuccin-mocha --color-theme=$fish_terminal_color_theme
            case '*'
                fish_config theme choose default
        end
    end
    __fish_follow_terminal_theme
end
set -gx LS_COLORS ''
set -gx BAT_THEME ansi
set -gx FZF_DEFAULT_OPTS '--color=16'

# pnpm
set -gx PNPM_HOME "/home/mvarble/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
