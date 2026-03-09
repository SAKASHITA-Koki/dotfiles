{ lib }:
lib.fix (self:
  lib.mapAttrs (_: path: (import path) (self // { inherit lib; })) {
    modularize-commands = ./modularize-commands.nix;
    options = ./options.nix;
  }
)
