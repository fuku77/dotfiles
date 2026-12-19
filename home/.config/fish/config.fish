function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

if status is-interactive # Commands to run in interactive sessions can go here

    # No greeting
    set fish_greeting

    # Use starship
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != linux
        starship init fish | source
        # enable_transience
    end
    # if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    #     cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    # end
    # if not set -q TMUX
    #     if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    #         cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    #     end
    # end

    # Aliases

    # must install eza here
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    if test "$TERM" != linux
        alias ls 'eza --icons always --git'
    end
    if test "$TERM" = xterm-kitty
        alias ssh 'kitten ssh'
    end
    alias su 'sudo -i'
    alias ff fastfetch
    alias cls clear
    alias bt btop
    alias lzg lazygit

    #path
    fish_add_path -g ".local/bin/"
end
