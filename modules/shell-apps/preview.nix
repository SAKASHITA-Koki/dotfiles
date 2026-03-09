{ pkgs, ... }:
let
  detail_format = "%-16s %s\n";
in
{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "preview";
      runtimeInputs = [
        pkgs.ffmpeg
        pkgs.gnugrep
        pkgs.coreutils
        pkgs.gnused
        pkgs.bat
        pkgs.eza
      ];
      text = ''
        target="$1"

        if [ -z "$target" ]; then
          exit 0
        fi
        if [ ! -e "$target" ]; then
          exit 1
        fi

        if [ -f "$target" ]; then
          case "''${target,,}" in
            *.mov|*.avi|*.mp4)
              probe="$(ffprobe -i "$target" -show_streams -show_format -hide_banner 2>/dev/null \
                | grep \
                  -e '^codec_name=' \
                  -e '^width=' \
                  -e '^height=' \
                  -e '^display_aspect_ratio=' \
                  -e '^duration=' \
                  -e '^size=' \
                | uniq)"
              pretty_probe="$(ffprobe -i "$target" -pretty -show_format -hide_banner 2>/dev/null \
                | grep -e '^duration=' \
                | uniq)"
              width="$(echo "$probe" | grep -e '^width' | cut -d '=' -f 2)"
              height="$(echo "$probe" | grep -e '^height' | cut -d '=' -f 2)"
              resolution="''${width}x''${height}"
              aspect_ratio="$(echo "$probe" | grep -e '^display_aspect_ratio' | cut -d '=' -f 2)"
              duration="$(echo "$pretty_probe" \
                | grep -e '^duration' \
                | cut -d '=' -f 2 \
                | sed 's/^00*://' \
                | sed 's/\.[0-9]*$//')"
              size="$(echo "$probe" | grep -e '^size' | cut -d '=' -f 2)"
              human_readable_size="$(echo "$size" | numfmt --to=iec)B"
              # codec="$(echo "$probe" | grep -e '^codec_name' | cut -d '=' -f 2)"
              printf "${detail_format}" "Resoluation"  "$resolution"
              printf "${detail_format}" "Aspect-ratio" "$aspect_ratio"
              printf "${detail_format}" "Duration"     "$duration"
              printf "${detail_format}" "Size"         "$human_readable_size"
              exit 0
              ;;
            *)
              bat --color=always "$target"
              exit 0
              ;;
          esac
        fi

        if [ -d "$target" ]; then
          exa --tree --color=always --icons --git-ignore --level 2 "$target" 2>/dev/null
          exit 0
        fi

        echo "Preview unavailable"
        exit 1
      '';
    })
  ];
}
