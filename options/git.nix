{ lib, ... }:
{
  options.module-git.extra = lib.mkOption {
    type = lib.types.attrsOf lib.types.anything;
    default = {};
    description = "Extra git config, recursively merged across modules";
  };
}
