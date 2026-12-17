# disable startup message
set fish_greeting
set TERM "xterm-256color"

# echo "><(((\">"
echo "
|\   \\\\__     "(set_color blue)"o"(set_color normal)"
| \_/    o \    "(set_color blue)"o"(set_color normal)"
> _   (( <_  "(set_color blue)"oo"(set_color normal)"
| / \__+___/
|/     |/
"

# vim mode
set -g fish_key_bindings fish_vi_key_bindings

# bind -M insert ctrl-w backward-kill-bigword
bind -M insert ctrl-backspace backward-kill-bigword
bind -M insert ctrl-h backward-kill-bigword

# vim mode cursor
function fish_mode_prompt
  switch $fish_bind_mode
    case default
      echo -en "\e[2 q"
      set_color -o brwhite
    case insert
      echo -en "\e[6 q"
      set_color -o brwhite
    case replace_one
      echo -en "\e[4 q"
      set_color -o brwhite
    case visual
      echo -en "\e[2 q"
      set_color -o brwhite
    case '*'
      echo -en "\e[2 q"
      set_color -o brwhite
  end
  set_color normal
end
