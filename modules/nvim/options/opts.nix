{ config, lib, ... } @ input:
let
  defaultOpts = {
    backspace     = [ "indent" "eol" "start" ];
    showcmd       = false;
    virtualedit   = "block";
    wildmode      = "list:full";
    spell         = false;
    formatoptions = "l";
    clipboard     = "unnamedplus";
    timeoutlen    = 500;

    # Appearance
    number     = true;
    cursorline = true;
    laststatus = 2;
    statusline = "%m%f = %l:%c [%p%%]";
    fillchars  = {
      horiz     = " ";
      horizup   = " ";
      horizdown = " ";
      vert      = " ";
      vertleft  = " ";
      vertright = " ";
      verthoriz = " ";
      eob       = " ";
    };
    winborder  = "single";
    signcolumn = "yes";
    wrap       = false;

    # Indentation
    # When 'softtabstop' is zero, expandtab is disabled.
    # Or when it is negative value(-1), the 'shiftwidth' value is used instead.
    # When 'shiftwidth' is zero, the 'tabstop' value is used instead.
    # So, both of values softtabstop=-1 and shiftwidth=0 results in
    # the 'tabstop' value.
    smartindent = false;
    autoindent  = true;
    expandtab   = true;
    tabstop     = 2;
    softtabstop = -1;
    shiftwidth  = 0;

    # Make tabs and spaces visible
    list      = true;
    listchars = { tab = "  ▸"; lead = "·"; trail = "·"; };

    # Searching
    ignorecase = true;
    smartcase  = true;
    incsearch  = true;
    wrapscan   = true;
    hlsearch   = false;
  };


  nvimLib = (import ../lib.nix) input;
  valueType = nvimLib.luaValueType;
  optstr =
    builtins.concatStringsSep
      "\n"
      (builtins.attrValues (builtins.mapAttrs
        (opt: value: ''vim.opt["${builtins.toJSON opt}"] = ${serialize value}'')
        config.module-nvim.opts));
in
{
  config.module-nvim.init = lib.mkOrder 500 optstr;
  options.module-nvim.opts = lib.mkOption {
    type = lib.types.attrsOf valueType;
    default = defaultOpts;
  };
}
