_:
{
  xdg.configFile."navi/cheats/ssh.cheat".text = ''
    % ssh

    # Add a private key to ssh-agent
    ssh-add "<private_key>"

    $ private_key: full_path="$(find ~/.ssh -type f ! -name '*.pub' -exec sh -c 'head -n 1 "$1" | grep -q "PRIVATE KEY" && echo "$1"' _ {} \;)"; echo "$(basename "$full_path")	$full_path" --- --delimiter '	' --column 2
  '';
}
