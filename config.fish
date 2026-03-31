#source /usr/share/cachyos-fish-config/cachyos-config.fish
set -g fish_greeting ""

# Чтобы Pure точно загрузился, можно явно вызвать инициализацию fisher
if test -f ~/.config/fish/functions/fisher.fish
    # Тут ничего делать не нужно, fish сам подхватит функции
end

function fish_user_key_bindings
    bind \cd delete-or-exit
end

fish_add_path ~/.local/bin

if status is-interactive
    # Заменяем стандартный ls на eza с иконками
    alias ls='eza --icons=always --color=always --group-directories-first'
    alias la='eza --icons=always --color=always --group-directories-first -a'
    alias ll='eza --icons=always --color=always --group-directories-first -l'
    alias lt='eza --icons=always --color=always --group-directories-first --tree'

    # Удобные сокращения для конфигов (раз ты часто в них сидишь)
    alias conf-hypr='cd ~/.config/hypr && micro hyprland.conf'
    alias conf-niri='cd ~/.config/niri && micro config.kdl'
    alias conf-fish='micro ~/.config/fish/config.fish'

    # Быстрые команды
    alias ..='cd ..'
    alias ...='cd ../..'
    alias mc='micro'
    alias update='sudo pacman -Syu'

    set -g fish_greeting ""
end
set -gx STARSHIP_CONFIG ~/.config/starship.toml
starship init fish | source
