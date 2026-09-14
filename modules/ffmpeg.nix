{
  pkgs,
  ...
}:
let
  modularize-commands = import ../lib/modularize-commands.nix;
in
{
  home.packages = [ pkgs.ffmpeg ];
  imports = [
    (modularize-commands ../commands/notify.nix)
  ];
  module-navi.cheats.ffmpeg = ''
    % ffmpeg, video


    # Compress video
    : <video>; filename="$(basename '<video>')"; \
    ffmpeg \
      -i "<video>" \
      -r 30.0 \
      -vf "scale=if(gte(iw\,ih)\,min(<size>\,iw)\,-2):if(lt(iw\,ih)\,min(<size>\,ih)\,-2)" \
      -an \
      -crf 28 \
      -y \
      -hide_banner \
      -loglevel warning \
      "<video>.mp4" \
    && notify "✅️ Success" "$filename" \
    || notify "❌️ Failed" "$filename"

    # Compress video with scale
    : <video>; filename="$(basename '<video>')"; \
    : <scale>; scale="$(echo "<scale>" | sed 's/\([0-9]\{1,\}\)%/\1/')"; \
    ffmpeg \
      -i "<video>" \
      -r 30.0 \
      -vf "scale=trunc(iw*$scale/100/2)*2:trunc(ih*$scale/100/2)*2" \
      -an \
      -crf 28 \
      -y \
      -hide_banner \
      -loglevel warning \
      "<video>.mp4" \
    && notify "✅️ Success" "$filename" \
    || notify "❌️ Failed" "$filename"

    # Mute videos
    : <video>; filename="$(basename '<video>')"; \
    ffmpeg \
      -i "<video>" \
      -an \
      -y \
      -hide_banner \
      -loglevel warning \
      "<video>.mp4" \
    && notify "✅️ Success" "$filename" \
    || notify "❌️ Failed" "$filename"



    $ video: \
      find . \( -maxdepth 2 -name "*.mov" -o -name "*.avi" -o -name "*.mp4" \) \
      | sed 's/^\.\///' --- --preview 'preview {}'

    $ size: \
      echo -e "1920	1080	(FHD)\n1600	900	(HD+)\n1280	720	(720p)\n960	540\n640	360" \
      --- --column 1 --delimiter "	"

    $ scale: echo -e "100%\n90%\n80%\n70%\n60%\n50%\n40%\n30%\n20%\n10%"
  '';
}
