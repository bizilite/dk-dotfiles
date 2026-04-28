if status is-interactive
    set -g fish_color_normal brwhite
    set -g fish_color_command brwhite --bold
    set -g fish_color_param brwhite
    set -g fish_color_keyword brmagenta
    set -g fish_color_quote brwhite
    set -g fish_color_redirection brblue
    set -g fish_color_end brmagenta
    set -g fish_color_error red --bold
    set -g fish_color_comment 555
    set -g fish_color_selection brwhite --background=brblack
    set -g fish_color_search_match bryellow --background=brblack
    set -g fish_color_operator brcyan
    set -g fish_color_escape brcyan
    set -g fish_color_autosuggestion 555
    set -g fish_color_user brwhite
    set -g fish_color_host brwhite
    set -g fish_color_host_remote brwhite
    set -g fish_color_status red
    set -g fish_color_cwd green
    set -g fish_color_cwd_root red
    set -g fish_color_valid_path --underline
end
set -x LC_ALL ru_RU.UTF-8
set -x LANGUAGE ru_RU.UTF-8
set PATH $PATH /home/bizilite/.local/bin

function fish_user_key_bindings
    set -g fish_cursor_default block
    set -g fish_cursor_insert block
    set -g fish_cursor_replace_one block
    set -g fish_cursor_visual block
end
