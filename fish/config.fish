if status is-interactive
    # Commands to run in interactive sessions can go here
    # ~/.config/fish/config.fish

    # Не выполнять в неинтерактивных сессиях
    status is-interactive; or return

    # --- Алиасы ---
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias server='ssh traliran@server'
    alias pyserve='python -m http.server 3000'
    alias clf='clear && printf "\e[3J" && fastfetch'
    alias vim='nvim'
    alias sstat="ssh traliran@server 'fastfetch --logo none && uptime'"
    # --- Переменные окружения ---
    set -gx EDITOR nvim
    set -gx VISUAL nvim
    set -gx GPG_TTY (tty)

    # --- PATH ---
    fish_add_path /home/traliran/.opencode/bin
    fish_add_path /home/traliran/.local/bin

    # --- Инструменты ---
    starship init fish | source
    fzf --fish | source

    # --- Приветствие ---
    fastfetch
    set -g fish_greeting

end
