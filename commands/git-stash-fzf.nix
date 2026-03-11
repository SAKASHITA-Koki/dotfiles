{ pkgs, ... }:
{
  app = pkgs.writeShellApplication {
    name = "git-stash-fzf";
    runtimeInputs = with pkgs; [
      git
      fzf
      gnused
      gawk
      coreutils
      delta
      bat
    ];
    text = ''
      set -euo pipefail

      error()   { echo $'\e[31mERROR:\e[0m' "$*" >&2; exit 1; }
      abort() { echo "Aborted"; exit 0; }

      require_git_repo() {
        git rev-parse --git-dir &>/dev/null || error "Not inside a git repository."
      }

      is_dirty() {
        [[ -n "$(git status --porcelain 2>/dev/null)" ]]
      }

      format_stash_entry() {
        local stash_id="$1"
        local date branch
        date=$(git log -1 --format="%ad" --date=format:"%Y-%m-%d %H:%M" "$stash_id" 2>/dev/null)
        branch=$(git log -1 --format="%s" "$stash_id" 2>/dev/null \
          | sed 's/^WIP on \(.*\):.*/\1/')
        [[ -z "$branch" ]] && branch="N/A"
        branch=$(printf '%s' "$branch" | tr '\t' ' ')
        printf 'Pop\t%s\t%s\t%s\n' "$branch" "$date" "$stash_id"
      }

      require_git_repo

      dirty=false
      is_dirty && dirty=true

      stash_refs=()
      while IFS= read -r line; do
        [[ -n "$line" ]] && stash_refs+=("$line")
      done < <(git stash list --format="%gd" 2>/dev/null)

      if ! $dirty && (( ''${#stash_refs[@]} == 0 )); then
        echo "Nothing to do: working tree is clean and no stashes exist." >&2
        exit 1
      fi

      current_branch=$(git symbolic-ref --short HEAD 2>/dev/null || echo "detached")

      entries=()

      if $dirty; then
        entries+=("Push	''${current_branch}	now")
      fi

      for ref in "''${stash_refs[@]+"''${stash_refs[@]}"}"; do
        entries+=("$(format_stash_entry "$ref")")
      done

      header=$'OP\tBRANCH\tDATE'

      chosen=$(
        printf '%s\n' "''${entries[@]+"''${entries[@]}"}" \
        | fzf \
            --delimiter=$'\t' \
            --with-nth=1,2,3 \
            --header="$header" \
            --no-multi \
            --preview="
              op={1}
              stash_id={4}
              if [[ \"\$op\" == Pop && -n \"\$stash_id\" ]]; then
                git stash show --color=always -p -u \"\$stash_id\" 2>/dev/null \
                  | delta --paging=never \
                  || echo '(no diff available)'
              else
                git -c color.status=always status --short -u 2>/dev/null \
                  || echo '(nothing to show)'
              fi
            "
      ) || abort

      [[ -z "$chosen" ]] && abort

      op=$(printf '%s' "$chosen" | cut -f1)
      stash_id=$(printf '%s' "$chosen" | cut -f4)

      case "$op" in
        Push)
          selected_files=$(
            git -c color.status=always status --short -u \
            | fzf \
                --ansi \
                --multi \
                --nth=2.. \
                --with-nth=1,2 \
                --header="Select files to stash (TAB to multi-select, Enter for all)" \
                --bind='ctrl-a:select-all' \
                --preview="
                  f=\$(echo {} | awk '{print \$NF}')
                  if git ls-files --error-unmatch \"\$f\" &>/dev/null; then
                    git diff HEAD --color=always -- \"\$f\" 2>/dev/null | delta --paging=never
                  else
                    bat --style=header,grid --paging=never --color=always -- \"\$f\" 2>/dev/null
                  fi
                " \
            | cut -c4-
          ) || abort

          stash_args=()
          while IFS= read -r f; do
            stash_args+=("$f")
          done <<< "$selected_files"
          [[ ''${#stash_args[@]} -eq 0 ]] && abort
          git stash push -q --include-untracked -- "''${stash_args[@]}"
          ;;
        Pop)
          [[ -z "$stash_id" ]] && error "Could not determine stash ID from selection."
          git stash pop -q "$stash_id"
          ;;
        *)
          error "Unknown operation: ''${op}"
          ;;
      esac
    '';
  };
}
