# gwt bash completion
# Source this in ~/.bashrc or place in /etc/bash_completion.d/

_gwt_completions() {
  local cur prev opts
  COMPREPLY=()
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD - 1]}"

  # Top-level options
  opts="-b -l -r -h --help --list --remove --no-prefix"

  # If previous word was -b or -r, complete branch names
  if [[ "$prev" == "-b" || "$prev" == "-r" || "$prev" == "--remove" ]]; then
    local branches
    branches=$(git for-each-ref --format='%(refname:short)' refs/heads/ 2>/dev/null)
    COMPREPLY=($(compgen -W "$branches" -- "$cur"))
    return 0
  fi

  # If current word starts with -, complete options
  if [[ "$cur" == -* ]]; then
    COMPREPLY=($(compgen -W "$opts" -- "$cur"))
    return 0
  fi

  # Default: complete branch names (local + remote without remote prefix)
  local branches
  branches=$(git for-each-ref --format='%(refname:short)' refs/heads/ refs/remotes/ 2>/dev/null | sed 's|^origin/||' | sort -u)
  COMPREPLY=($(compgen -W "$branches" -- "$cur"))
  return 0
}

complete -F _gwt_completions gwt
