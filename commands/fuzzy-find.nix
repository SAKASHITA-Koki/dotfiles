{ pkgs, ... } @ inputs:
{
  module-shell.abbrs.ffd = "fuzzy-find";
  app = pkgs.writeShellApplication {
    name = "fuzzy-find";
    runtimeInputs = [
      pkgs.fd
      pkgs.fzf
      pkgs.gnused
      pkgs.coreutils
      (import ./preview.nix inputs).app
    ];
    text = ''
      base_dir=""
      depth="0"
      all=0
      type_=""
      query=""
      multi=0

      while [ $# -gt 0 ]; do
        case "$1" in
          -d|--depth)
            depth="$2"
            shift 2
            ;;
          -a|--all|--hidden)
            all=1
            shift
            ;;
          -t|--type)
            type_="$2"
            shift 2
            ;;
          -q|--query)
            query="$2"
            shift 2
            ;;
          -m|--multi)
            multi=1
            shift 1
            ;;
          --)
            shift
            break
            ;;
          -*)
            echo "unknown option: $1" >&2
            exit 1
            ;;
          *)
            if [ -z "$base_dir" ]; then
              base_dir="$1"
              shift
            else
              echo "too many non-option arguments" >&2
              exit 1
            fi
            ;;
        esac
      done


      base_dir="''${base_dir:-.}"
      base_dir="''${base_dir%/}"

      fd_options="--follow"
      if [ "$depth" -gt 0 ]; then
        fd_options="$fd_options --max-depth $depth"
      fi
      if [ "$all" -gt 0 ]; then
        fd_options="$fd_options --hidden"
      fi
      if [ -n "$type_" ]; then
        fd_options="$fd_options --type $type_"
      fi

      fzf_options="-0 -1"
      if [ -n "$query" ]; then
        fzf_options="$fzf_options --query $query"
      fi
      if [ "$multi" -gt 0 ]; then
        fzf_options="$fzf_options --multi"
      fi

      files=$(eval "fd $fd_options . \"$base_dir\"")
      # shellcheck disable=SC2001
      display_files=$(echo "$files" | sed "s|^$base_dir/||")
      selected=$(eval "echo \"$display_files\" | fzf $fzf_options --preview 'preview $base_dir/{}'")

      if [ -n "$selected" ]; then
        echo "$selected" | while IFS= read -r selected_path; do
          echo "$base_dir/$selected_path"
        done
        exit 0
      else
        # echo "no file or directory selected" >&2
        exit 1
      fi
    '';
  };
}
