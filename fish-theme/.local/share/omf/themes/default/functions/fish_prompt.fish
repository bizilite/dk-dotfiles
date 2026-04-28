# Настройки цветов
set -g fish_color_error brred --bold
set -g fish_color_quote brwhite
set -g fish_color_cwd brwhite

function fish_prompt
    set -l last_command_status $status
    set -l cwd

    # Определяем путь
    if test "$theme_short_path" = yes
        set cwd (basename $PWD)
    else
        set cwd (string replace $HOME ' ~' $PWD)
    end

    # Цвета
    set -l normal_color (set_color brwhite)
    set -l success_color (set_color brwhite)
    set -l error_color (set_color $fish_color_error 2> /dev/null; or set_color red --bold)
    set -l directory_color (set_color $fish_color_quote 2> /dev/null; or set_color brwhite)
    set -l repository_color (set_color $fish_color_cwd 2> /dev/null; or set_color brwhite)

    # --- ЛОГИКА ОТСТУПА ---
    # Печатаем пустую строку только если это не самый первый промпт при открытии
    if set -q IS_NOT_FIRST_PROMPT
        echo ""
    else
        set -g IS_NOT_FIRST_PROMPT true
    end

    # --- ВЕРХНЯЯ СТРОКА (Путь и Git) ---
    echo -n -s $directory_color $cwd $normal_color

    if git_is_repo
        echo -n -s " on " $repository_color (git_branch_name) $normal_color " "

        set -l list
        if test "$theme_stash_indicator" = yes; and git_is_stashed
            set list $list "≡"
        end
        if git_is_touched
            set list $list "⨯"
        end
        echo -n $list

        if test -z "$list"
            echo -n -s (git_ahead "↑" "↓" "⥄" "◦")
        end
    end

    # --- НИЖНЯЯ СТРОКА (Символ ввода) ---
    echo "" # Переход на новую строку для ❯

    set -l prompt_string " ❯ "

    if test $last_command_status -eq 0
        echo -n -s $success_color $prompt_string $normal_color
    else
        echo -n -s $error_color $prompt_string $normal_color
    end
end

function fish_right_prompt
    set_color brwhite
    date "+%H:%M:%S"
    set_color normal
end
