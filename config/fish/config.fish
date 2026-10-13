set fish_greeting
set -gx fish_escape_delay_ms 300
set -gx LANG en_US.UTF-8
set -gx LC_ALL en_US.UTF-8
set -gx PATH /opt/homebrew/bin $PATH
set -gx PATH $HOME/.orbstack/bin $PATH
set -gx GOPATH $HOME/Projects/golang
set -gx PATH $GOPATH/bin $PATH
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -gx LG_CONFIG_FILE "$HOME/.config/lazygit/config.yml"

# editor configuration
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx PAGER bat

# color output
set -gx CLICOLOR 1
set -gx GREP_COLOR '1;32'
set -gx LESS '-R'

# history
set -gx HISTSIZE 10000
set -gx SAVEHIST 10000
set -gx fish_history_append true
set -gx fish_history_ignore_dups true

export SKIM_DEFAULT_OPTIONS="$SKIM_DEFAULT_OPTIONS \
--color=fg:#cdd6f4,bg:#1e1e2e,matched:#313244,matched_bg:#f2cdcd,current:#cdd6f4,current_bg:#45475a,current_match:#1e1e2e,current_match_bg:#f5e0dc,spinner:#a6e3a1,info:#cba6f7,prompt:#89b4fa,cursor:#f38ba8,selected:#eba0ac,header:#94e2d5,border:#6c7086"

# abbreviations
abbr tg 'topgrade'
abbr ff 'fastfetch'
abbr ls 'eza --all --long --icons --git'
abbr bubu 'brew update && brew outdated && brew upgrade && brew cleanup'
abbr flushdns 'sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'
abbr rlp 'rm -rf /private$(getconf DARWIN_USER_DIR)com.apple.dock.launchpad; killall Dock'

# connect to vps
abbr cbs 'ssh 141.144.253.216 -l golman' # server with bazar bot
abbr cps 'ssh 188.166.43.61 -l golman'   # panda's server

# external tools init
sk --shell fish | source
zoxide init fish | source
starship init fish | source

# functions
function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

function weather
    if test (count $argv) -eq 0
        curl wttr.in
    else
        curl wttr.in/$argv[1]
    end
end
