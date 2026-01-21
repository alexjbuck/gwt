# gwt

A simple git worktree wrapper that checks out branches into sibling directories prefixed with the repo name.

## Why?

Git worktrees let you have multiple branches checked out simultaneously in separate directories. `gwt` simplifies the workflow by:

- Automatically placing worktrees in sibling directories (not subdirectories)
- Prefixing directories with the repo name to avoid confusion across projects
- Converting branch names to directory-safe names (`feat/new-api` → `myrepo-feat_new-api/`)
- Providing tab completion for branch names

## Installation

```bash
make install
```

Then add to your shell config:

**Bash** (`~/.bashrc`):
```bash
source ~/.bash_completion.d/gwt
```

**Zsh** (`~/.zshrc`):
```zsh
fpath=(~/.zsh/completions $fpath)
autoload -Uz compinit && compinit
```

### Optional: Auto-cd wrapper

Add this function to automatically cd into the new worktree:

```bash
gwtcd() { local t; t=$(gwt "$@") && cd "$t"; }
```

## Usage

```
gwt <branch>           # checkout existing branch
gwt -b <branch>        # create new branch and worktree
gwt -l                 # list worktrees
gwt -r <branch>        # remove worktree by branch name
gwt --no-prefix        # don't prefix directory with repo name
gwt -h                 # help
```

## Examples

```bash
# Check out an existing branch (from myrepo/)
gwt main                 # creates ../myrepo-main/

# Branch names with slashes become underscores
gwt feat/new-api         # creates ../myrepo-feat_new-api/

# Create a new branch
gwt -b fix/bug-123       # creates branch and ../myrepo-fix_bug-123/

# Remove a worktree
gwt -r feat/old-branch   # removes ../myrepo-feat_old-branch/

# Skip the repo prefix
gwt --no-prefix develop  # creates ../develop/

# List all worktrees
gwt -l
```

## Directory Layout

Given a repo at `~/projects/myrepo/`:

```
~/projects/
├── myrepo/              # original checkout (e.g., main)
├── myrepo-feat_new-api/ # gwt feat/new-api
├── myrepo-fix_bug-123/  # gwt -b fix/bug-123
└── myrepo-develop/      # gwt develop
```

This keeps worktrees clearly associated with their repo, even when you have multiple projects in the same parent directory.

## Uninstall

```bash
make uninstall
```
