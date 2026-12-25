# Environment for every fish, including scripts and `fish -c`
eval (/opt/homebrew/bin/brew shellenv fish)

set -gx LANG en_US.UTF-8
set -gx GOPATH $HOME/Projects/golang

# Put toolchain dirs before Homebrew; fish_add_path keeps PATH free of duplicates
fish_add_path --path --move $HOME/.local/bin $GOPATH/bin /opt/homebrew/bin /opt/homebrew/sbin

set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -gx LG_CONFIG_FILE "$HOME/.config/lazygit/config.yml"

# editor configuration
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx PAGER bat

# color output
set -gx CLICOLOR 1
# macOS grep is BSD grep: it reads the deprecated GREP_COLOR, not GREP_COLORS
set -gx GREP_COLOR '1;32'
set -gx LESS -R

# Everything below is for interactive shells only
if not status is-interactive
    return
end

set -g fish_greeting
# 300ms window so that Esc Esc (sudo prefix) is easy to hit; default is 30ms
set -g fish_escape_delay_ms 300

# TokyoNight; `choose` (unlike `save`) follows fish_terminal_color_theme, so the
# [light]/[dark] sections of the theme switch automatically
if test -f "$__fish_config_dir/themes/TokyoNight.theme"
    fish_config theme choose TokyoNight
end

# sk and starship follow the same light/dark choice: TokyoNight Day or Moon
set -g __starship_config_dark $HOME/.config/starship.toml
set -q STARSHIP_CONFIG; and set -g __starship_config_dark $STARSHIP_CONFIG

function __light_dark_colors --on-variable fish_terminal_color_theme
    if test "$fish_terminal_color_theme" = light
        set -gx SKIM_DEFAULT_OPTIONS "--color=fg:#3760bf,bg:#e1e2e7,matched:#3760bf,matched_bg:#b7c1e3,current:#3760bf,current_bg:#c4c8da,current_match:#e1e2e7,current_match_bg:#f52a65,spinner:#587539,info:#9854f1,prompt:#2e7de9,cursor:#f52a65,selected:#b15c00,header:#007197,border:#848cb5"
        # starship has no light/dark switch, so it gets a copy of its config with the Day palette
        set -l day $HOME/.cache/starship-tokyonight-day.toml
        mkdir -p $HOME/.cache
        string replace 'palette = "tokyonight_moon"' 'palette = "tokyonight_day"' <$__starship_config_dark >$day
        set -gx STARSHIP_CONFIG $day
    else
        set -gx SKIM_DEFAULT_OPTIONS "--color=fg:#cdd6f4,bg:#1e1e2e,matched:#313244,matched_bg:#f2cdcd,current:#cdd6f4,current_bg:#45475a,current_match:#1e1e2e,current_match_bg:#f5e0dc,spinner:#a6e3a1,info:#cba6f7,prompt:#89b4fa,cursor:#f38ba8,selected:#eba0ac,header:#94e2d5,border:#6c7086"
        set -gx STARSHIP_CONFIG $__starship_config_dark
    end
end
__light_dark_colors

# Esc Esc toggles sudo in front of the command line (or the last command if empty)
bind escape,escape 'fish_commandline_prepend sudo'

# abbreviations (expanded on Space/Enter)
# updates
abbr --add bubu 'brew update && brew outdated && brew upgrade && brew cleanup && brew cu -ayf'
abbr --add tg topgrade

# system
abbr --add flushdns 'sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'
abbr --add rlp 'rm -rf /private$(getconf DARWIN_USER_DIR)com.apple.dock.launchpad; killall Dock'
abbr --add rmds 'sudo find / -name .DS_Store -type f -delete'

# tools
abbr --add ff fastfetch
abbr --add ls 'eza --all --long --icons --git'
abbr --add cat bat
abbr --add df duf
abbr --add du dust
abbr --add ps procs
abbr --add g lazygit
abbr --add bt btop
abbr --add yt yt-dlp

# git / fun
abbr --add rc 'git commit -m (curl -s whatthecommit.com/index.txt)'
abbr --add aff 'curl -s https://www.affirmations.dev/ | jq -r .affirmation'

# connect to vps
abbr --add cbs 'ssh 141.144.253.216 -l ubuntu' # server with bazar bot
abbr --add cps 'ssh 188.166.43.61 -l golman' # panda's server

# external tools init
sk --shell fish | source
zoxide init fish | source
starship init fish | source

# functions
function y
    set -l tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
        builtin cd -- "$cwd"
    end
    command rm -f -- "$tmp"
end

function weather
    if test (count $argv) -eq 0
        curl wttr.in
    else
        curl wttr.in/$argv[1]
    end
end

