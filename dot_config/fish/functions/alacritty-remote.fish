function alacritty-remote --wraps alacritty --description 'Alacritty with a dark palette, for remote sessions'
    alacritty --config-file ~/.config/alacritty-remote.toml $argv
end
