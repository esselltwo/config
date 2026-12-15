#!/usr/bin/env bash

work_tree=${TODO_DROPBOX_DIR:-"$HOME/Dropbox/todo"}
git_dir=${TODO_GIT_DIR:-"$HOME/.local/share/todo-git/.git"}

wait_to_close() {
    printf '\nPress any key to close.\n' >&2
    read -r -n 1 -s
    exit 1
}

dropbox_conflicts() {
    local conflict found=1
    shopt -s dotglob nocaseglob nullglob
    for conflict in "$work_tree"/*'conflicted copy'*; do
        if [[ -f "$conflict" ]]; then
            printf 'Dropbox conflict copy: %s\n' "$conflict" >&2
            found=0
        fi
    done
    return "$found"
}

open_lazygit() {
    lazygit --git-dir "$git_dir" --work-tree "$work_tree"
    local result=$?
    if (( result != 0 )); then
        printf 'lazygit exited with status %s.\n' "$result" >&2
        wait_to_close
    fi
    exit 0
}

cd -- "$work_tree" || wait_to_close
if dropbox_conflicts; then
    open_lazygit
fi

if "$work_tree/todo-sync"; then
    exec tuxedo
fi

printf '\ntodo-sync failed.\n' >&2
unmerged=$(git --git-dir="$git_dir" --work-tree="$work_tree" ls-files --unmerged)
if dropbox_conflicts || [[ -n "$unmerged" ]] ||
    git --git-dir="$git_dir" --work-tree="$work_tree" rev-parse --quiet --verify MERGE_HEAD >/dev/null; then
    open_lazygit
fi
wait_to_close
