starship init fish | source

set fish_greeting ""
bind tab accept-autosuggestion

set -gx STARSHIP_CONFIG "$HOME/.config/starship/starship.toml"
