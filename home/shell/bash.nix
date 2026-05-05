{
  pkgs,
  username,
  ...
}: {
  hjem.users.${username} = {
    files.".bashrc".text = ''
      export PS1="\W λ "

      alias ls='ls --color=auto'
      alias grep='grep --color=auto'
      alias fgrep='fgrep --color=auto'
      alias egrep='egrep --color=auto'

      alias cp='cp -r'
      alias rm='rm -rf'
      alias zip='zip -r'

      # Fuzzy cd
      CDHISTFILE="$HOME/.cd_history"

      cd() {
          if [ $# -eq 0 ]; then
              command cd || return $?
              printf '%s\n' "$PWD" >> "$CDHISTFILE"
              return 0
          fi

          if [ "$1" = "-" ]; then
              command cd - || return $?
              printf '%s\n' "$PWD" >> "$CDHISTFILE"
              return 0
          fi

          if [ -d "$1" ]; then
              command cd "$@" || return $?
              printf '%s\n' "$PWD" >> "$CDHISTFILE"
              return 0
          fi

          local dir
          dir=$(tac "$CDHISTFILE" | fzf --filter "$1" | head -n 1)

          if [ -n "$dir" ] && [ -d "$dir" ]; then
              command cd "$dir" || return $?
              printf '%s\n' "$PWD" >> "$CDHISTFILE"
              return 0
          else
              echo "bash: cd: $1: No such file or directory (fuzzy match failed)" >&2
              return 1
          fi
      }

      # Completion
      . "${pkgs.bash-completion}/etc/profile.d/bash_completion.sh"
      nullglobStatus=$(shopt -p nullglob)
      shopt -s nullglob
      for p in $NIX_PROFILES; do
        for m in "$p/etc/bash_completion.d/"*; do
          . "$m"
        done
      done
      eval "$nullglobStatus"
      unset nullglobStatus p m
    '';
  };
}
