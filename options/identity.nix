{ config, lib, ... }:
let
  path = ../identities;
  cfg = config.identity;

  identityType = lib.types.submodule {
    options = {
      username = lib.mkOption { type = lib.types.str; };
      email = lib.mkOption { type = lib.types.str; };
      signing-key = lib.mkOption { type = lib.types.str; };
    };
  };

  loadIdentities = dir:
    if builtins.pathExists dir then
      let
        entries = builtins.readDir dir;
        nixFiles = lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name) entries;
      in
      lib.mapAttrs' (fileName: _: {
        name = lib.removeSuffix ".nix" fileName;
        value = import (dir + "/${fileName}");
      }) nixFiles
    else
      { };

  presetIdentities = loadIdentities path;
  identityNames = builtins.attrNames cfg.identities;
in
{
  options.identity = {
    active = lib.mkOption {
      type = lib.types.nullOr (lib.types.enum identityNames);
      default = if identityNames == [ ] then null else builtins.head identityNames;
      description = "Active identity name";
    };

    identities = lib.mkOption {
      type = lib.types.attrsOf identityType;
      default = presetIdentities;
      description = "Set of available identities";
    };

    username = lib.mkOption {
      type = lib.types.str;
      default = if cfg.active == null then "" else cfg.identities.${cfg.active}.username;
    };

    email = lib.mkOption {
      type = lib.types.str;
      default = if cfg.active == null then "" else cfg.identities.${cfg.active}.email;
    };

    signing-key = lib.mkOption {
      type = lib.types.str;
      default = if cfg.active == null then "" else cfg.identities.${cfg.active}.signing-key;
    };
  };
}
