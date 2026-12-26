#!/usr/bin/env bash
# Usage: update.sh check | apply
#
# check: compares this install with the official main branch. Changes no skill file.
#        Prints "up-to-date", "skipped: <reason>", or "update-available: <n>"
#        followed by up to five new commit subjects.
# apply: fast-forwards this install to the official main. Never discards local work.
#        Prints "updated: <commit>" or "failed: <reason>" (exit 1).

# FOCUS_SKILL_REPO exists only so the script can be tested against another repository.
REPO="${FOCUS_SKILL_REPO:-https://github.com/thonycsdev/focus-skill.git}"
TIMEOUT=10

mode="${1:-check}"
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"

stop() {
  if [ "$mode" = apply ]; then echo "failed: $1"; exit 1; fi
  echo "skipped: $1"; exit 0
}

case "$mode" in check | apply) ;; *) echo "usage: update.sh check|apply" >&2; exit 2 ;; esac

command -v git >/dev/null 2>&1 || stop "git not found"
# Without its own .git, git would act on whatever repository contains this folder.
[ -e "$dir/.git" ] || stop "not installed with git clone"

fetch=(git -C "$dir" fetch --quiet --no-tags "$REPO" refs/heads/main)
# macOS has no `timeout`; perl's alarm survives exec and does the same job.
command -v perl >/dev/null 2>&1 && fetch=(perl -e 'alarm shift; exec @ARGV' "$TIMEOUT" "${fetch[@]}")
{ GIT_TERMINAL_PROMPT=0 "${fetch[@]}"; } >/dev/null 2>&1 || stop "could not reach the official repository"

if git -C "$dir" merge-base --is-ancestor FETCH_HEAD HEAD 2>/dev/null; then
  if [ "$mode" = apply ]; then
    echo "updated: $(git -C "$dir" rev-parse --short HEAD)"
  else
    echo "up-to-date"
  fi
  exit 0
fi

if [ "$mode" = check ]; then
  echo "update-available: $(git -C "$dir" rev-list --count HEAD..FETCH_HEAD)"
  git -C "$dir" log -5 --format='- %s' HEAD..FETCH_HEAD
  exit 0
fi

branch="$(git -C "$dir" symbolic-ref --quiet --short HEAD)"
[ "$branch" = main ] || stop "the skill folder is on '${branch:-a detached commit}', not on main"
git -C "$dir" merge-base --is-ancestor HEAD FETCH_HEAD 2>/dev/null ||
  stop "the skill folder has local commits that are not in the official main"
git -C "$dir" merge --ff-only --quiet FETCH_HEAD >/dev/null 2>&1 ||
  stop "local changes in the skill folder conflict with the update"
echo "updated: $(git -C "$dir" rev-parse --short HEAD)"
