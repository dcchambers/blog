default:
    @just --list

# Commit changes to the Now page and optionally push them
now-commit:
    #!/usr/bin/env bash
    set -euo pipefail

    now_page="content/now.md"
    diff=$(git diff -- "$now_page")
    if [ -z "$diff" ]; then
      echo "No changes to commit in $now_page."
      exit 0
    fi

    printf '%s\n' "$diff"
    printf '\nCommit these changes? [y/N] '
    if ! IFS= read -r input; then
      echo "Aborted."
      exit 0
    fi
    if [ "$(printf '%s' "$input" | tr '[:upper:]' '[:lower:]')" != "y" ]; then
      echo "Aborted."
      exit 0
    fi

    commit_message="Update now page - $(date)"
    if ! git add -- "$now_page" || ! git commit -m "$commit_message"; then
      echo "Commit failed." >&2
      exit 1
    fi

    upstream=$(git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null || true)
    if [ -z "$upstream" ]; then
      echo "Cannot push: the current branch has no upstream branch." >&2
      exit 1
    fi

    if ! files_to_push=$(git log --format= --name-only "$upstream..HEAD" | sed '/^$/d' | awk '!seen[$0]++'); then
      echo "Cannot determine which files will be pushed." >&2
      exit 1
    fi

    if [ -n "$files_to_push" ]; then
      printf '\nFiles that will be pushed:\n'
      printf '%s\n' "$files_to_push" | while IFS= read -r file; do
        printf '  %s\n' "$file"
      done
    fi

    printf '\nPush these changes? [y/N] '
    if ! IFS= read -r input; then
      echo "Committed without pushing."
      exit 0
    fi
    if [ "$(printf '%s' "$input" | tr '[:upper:]' '[:lower:]')" = "y" ]; then
      if ! git push; then
        echo "Push failed." >&2
        exit 1
      fi
    else
      echo "Committed without pushing."
    fi

# Sync the Now page to dakota.omg.lol (requires OMG_KEY)
now-sync:
    @./scripts/now-sync.sh
