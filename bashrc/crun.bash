crun() {
  local name="${1%.c}"
  shift
  if [[ ! -e "$name" || "$name.c" -nt "$name" ]]; then
    gcc -Wall -g "$name.c" -o "$name" || return
  fi
  "./$name" "$@"
}

_crun() {
  [[ $COMP_CWORD -eq 1 ]] || return
  local cur="${COMP_WORDS[COMP_CWORD]}"
  COMPREPLY=( $(compgen -f -X '!*.c' -- "$cur") )
  COMPREPLY=( "${COMPREPLY[@]%.c}" )
}
complete -F _crun crun
