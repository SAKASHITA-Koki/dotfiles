{ config, ... }:
let
  hm_generation_date = generation: ''
    home-manager generations \
    | grep 'id ${generation}' \
    | awk '{ print $1, $2 }' \
    --- --fzf-overrides '-1' '';
in
{
  module-navi.cheats.nix = ''
    % nix

    # Update flake
    nix flake update

    # Run garbage collection
    nix store gc

    # Wipe profile history
    :  <profile_history>; \
      target="$(date -d '<profile_history>' +%s)"; \
      current="$(date -d "$(date +%Y-%m-%d)" +%s)"; \
      age="$(( (current - target) / 86400 ))d"; \
    nix profile wipe-history --older-than "$age"

    # Expire home-manager generations
    home-manager expire-generations "<hm_newer_generation_date>"

    # Remove home-manager generations
    home-manager remove-generations <hm_generations>

    # Switch home-manager profile
    home-manager switch --flake "''${DOT}#<hm_profile>"

    # Rebuild current home-manager profile
    home-manager switch --flake "''${DOT}#${config.name}"


    $ profile_history: \
      nix profile history \
      | grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' \
      | sort -u -r

    $ hm_generation: \
      (echo "ID	DATE	PKGS	PATH"; \
      home-manager generations \
      | awk ' \
        BEGIN { OFS = "	" } \
        { \
          date = $1 " " $2; \
          cmd="ls " $7 "/home-path/bin/ 2>/dev/null | wc -l"; \
          cmd | getline pkgs; close(cmd); \
          print $5, date, pkgs, $7 \
        }') \
      | column -t -s "	" \
      --- \
        --header-lines 1 \
        --column 1

    $ hm_generations: \
      (echo "ID	DATE	PKGS	PATH"; \
      home-manager generations \
      | awk ' \
        BEGIN { OFS = "	" } \
        { \
          date = $1 " " $2; \
          cmd="ls " $7 "/home-path/bin/ 2>/dev/null | wc -l"; \
          cmd | getline pkgs; close(cmd); \
          print $5, date, pkgs, $7 \
        }') \
      | column -t -s "	" \
      --- \
        --header-lines 1 \
        --column 1 \
        --multi \
        --expand

    $ hm_newer_generation: \
      home-manager generations \
      | awk -v id='<hm_generation>' ' \
        $5 == id { print prev } \
        { prev = $5 }' \
      --- --fzf-overrides '-1'

    $ hm_newer_generation_date: \
      ${hm_generation_date "<hm_newer_generation>"}

    $ hm_profile: \
      nix eval "''${DOT}#homeConfigurations" --apply builtins.attrNames 2>/dev/null \
      | tr -d '[]"' \
      | tr ' ' '\n' \
      | grep -v '^$'
  '';
}
