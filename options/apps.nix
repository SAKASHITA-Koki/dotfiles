{ lib, ... }:
let
  appType = lib.types.coercedTo
    lib.types.package
    (pkg: { package = pkg; })
    (lib.types.submodule appSubmodule);

  appSubmodule = { config, ... }: {
    options = {
      package = lib.mkOption {
        type = lib.types.package;
        description = "The package for the application";
      };
      command = lib.mkOption {
        type = lib.types.str;
        default = inferCommand config.package;
        description = "Command used to launch the application. Defaults to an inferred command.";
      };
    };
  };

  inferCommand = pkg:
    if pkg ? meta.mainProgram then
      pkg.meta.mainProgram
    else if pkg ? pname then
      pkg.pname
    else
      (builtins.parseDrvName pkg.name).name;

  appOption = lib.mkOption {
    type = lib.types.nullOr appType;
    default = null;
  };
in
{
  options.apps = {
    terminal = appOption;
    editor = appOption;
    filer = appOption;
    browser = appOption;
  };
}
