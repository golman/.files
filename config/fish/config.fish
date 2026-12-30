# Environment for every fish, including scripts and `fish -c`
if test -x /opt/homebrew/bin/brew
    eval (/opt/homebrew/bin/brew shellenv fish)
end

set -gx LANG en_US.UTF-8
set -gx GOPATH $HOME/Projects/golang

# OpenTUI (OpenCode) does not detect Rex for notifications, but Rex handles OSC 777
if test "$TERM_PROGRAM" = rex
    set -gx OPENTUI_NOTIFICATION_PROTOCOL osc777
end

# Put toolchain dirs before Homebrew; fish_add_path keeps PATH free of duplicates
fish_add_path --path --move $HOME/.local/bin $HOME/.cargo/bin $GOPATH/bin /opt/homebrew/bin /opt/homebrew/sbin

set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -gx LG_CONFIG_FILE "$HOME/.config/lazygit/config.yml"

# editor configuration
set -gx EDITOR hx
set -gx VISUAL hx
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

# TokyoNight: fish theme switches between Day and Night via fish_terminal_color_theme;
# sk has no auto switch, so it stays on Night
if test -f "$__fish_config_dir/themes/TokyoNight.theme"
    fish_config theme choose TokyoNight
end
set -gx SKIM_DEFAULT_OPTIONS "--color=fg:#c0caf5,bg:#1a1b26,matched:#c0caf5,matched_bg:#292e42,current:#c0caf5,current_bg:#283457,current_match:#1a1b26,current_match_bg:#f7768e,spinner:#9ece6a,info:#bb9af7,prompt:#7aa2f7,cursor:#f7768e,selected:#ff9e64,header:#7dcfff,border:#565f89"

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
abbr --add ls 'eza --all --long --icons --git --time-style="+%Y.%m.%d %H:%M:%S"'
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

# external tools init
carapace _carapace fish | source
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

