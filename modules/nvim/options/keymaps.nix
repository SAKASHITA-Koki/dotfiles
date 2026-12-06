{ config, lib, ... } @ input:
let
  default = {
    n = {
      U = k "<c-r>" "Redo";
      "<c-p>" = k "<cmd>put<cr>" "Paste on new line below";
      "<c-s-p>" = k "<cmd>put!<cr>" "Paste on new line above";

      sh = k "<c-w>h" "Move to the left window";
      sj = k "<c-w>j" "Move to the below window";
      sk = k "<c-w>k" "Move to the right window";
      sl = k "<c-w>l" "Move to he above window";
      sH = k "<c-w>H" "Move window to left";
      sJ = k "<c-w>J" "Move window to bottom";
      sK = k "<c-w>K" "Move window to top";
      sL = k "<c-w>L" "Move window to right";
      "<c-q>" = k ":q<cr>" "Close window";
      "<c-s-q>" = k ":wqa<cr>" "Quit";

      "<c-e>" = k ":e<cr>" "Edit current buffer";
      "<c-j>" = k ":bnext<cr>" "Swith to next buffer";
      "<c-k>" = k ":bprevious<cr>" "Switch to previous buffer";
      "<c-s-j>" = k ":tabnext<cr>" "Switch to next tab";
      "<c-s-k>" = k ":tabprevious<cr>" "Switch to previous tab";

      H = k "^" "Move cursor to he start of current line";
      L = k "$" "Move cursor to he end of current line";
      J = k "<c-d>" "Move cursor down half of the window";
      K = k "<c-u>" "Move cursor up half of the window";

      "<c-s-o>" = k "<c-i>" "Jump to newer position";
      "<c-n>" = lk "function () vim.diagnostic.goto_next({ float = true }) end"
                   "Jump to next diagnostic";
      "<c-s-n>" = lk "function () vim.diagnostic.goto_prev({ float = true }) end"
                     "Jump to next diagnostic";

      "+" = k "<c-a>" "Increment";
      "-" = k "<c-x>" "Decrement";
      "*" = lk
              ''function()
                  vim.fn.setreg("/", vim.fn.expand("<cword>"))
                  vim.o.hlsearch = true
                end''
              "Search the word under the cursor";
      "<esc><esc>" = k ":noh<cr>" "No highlight search";
      "g*" = k "*''cgn" "Substitute the word under cursor";
    };
    i = {
      jj = k "<esc>" "Switch to normal mode";
      "<c-h>" = k "<esc>^i" "Move cursor to the start of current line";
      "<c-j>" = k "<esc>o" "Append a new line below the current line";
      "<c-k>" = k "<esc>O" "Append a new line above the current line";
      "<c-l>" = k "<esc>A" "Move cursor to the end of current line";
      "<c-s-j>" = k "<esc>mzo<esc>`za"
                    "Append a new line below the current line without moving cursor";
      "<c-s-k>" = k "<esc>mzO<esc>`za"
                    "Append a new line above the current line without moving cursor";
      "<c-p>" = k "<esc>p`]a" "p paste";
      "<c-s-p>" = k "<esc>P`[i" "P paste";
    };
    v = {
      v = k "<c-v>" "Enter visual-block mode";
      y = k "y`]" "Yank the selected block";
      p = k "<esc>`[v`]" "Select last change";
      H = k "^" "Move cursor to the start of current line";
      L = k "$" "Move cursor to the end of current line";
      J = k "<c-d>" "Move cursor down half of the window";
      K = k "<c-u>" "Move cursor up half of the window";
    };
    c = {
      "<c-h>" = k "<left>" "Move cursor left";
      "<c-l>" = k "<right>" "Move cursor right";
    };
    t = {
      "<c-w>" = k "<c-\\><c-n><c-w>" "Move window";
      "<esc><esc><esc>" = "<c-\\><c-n>" "Swith to normal mode";
    };
    o = {
      H = "^" "Move cursor to the start of current line";
      L = "$" "Move cursor to the end of current line";
    };
  };

  nvimLib = (import ../lib.nix) input;
  luaExpressionType = nvimLib.luaExpressionType;
  serializeLuaExpression = nvimLib.serializeLuaExpression;
  serializeLuaValue = nvimLib.serializeLuaValue;
  k = mkKeymap;
  lk = mkLuaKeymap;
  ko = mkKeymapWithOpts;
  lko = mkLuaKeymapWithOpts;

  keymapDefinitionType = lib.types.submodule {
    options = {
      rhs = lib.mkOption { type = nvimLib.luaExpressionType; };
      opts = lib.mkOption {
        type = lib.types.submodule {
          options = {
            remap  = lib.mkOption { type = lib.types.bool; default = false; };
            silent = lib.mkOption { type = lib.types.bool; default = false; };
            expr   = lib.mkOption { type = lib.types.bool; default = false; };
            nowait = lib.mkOption { type = lib.types.bool; default = false; };
            desc   = lib.mkOption { type = lib.types.str; };
          };
        };
        default = mkKeymapOpts {};
      };
    };
  };
  modeKeymapsType = lib.types.attrsOf keymapDefinitionType;

  mkKeymapOpts = {
    remap ? false;
    silent ? false;
    expr ? false;
    nowait ? false;
    desc ? "";
  }: { inherit remap silent expr nowait desc; };
  mkKeymapWithOpts = rhs: desc: options: {
    rhs = nvimLib.mkLuaExpression rhs "string";
    opts = mkKeymapOpts (options // { inherit desc; });
  };
  mkLuaKeymapWithOpts = rhs: desc: options: {
    rhs = nvimLib.mkLuaExpression rhs "literal";
    opts = mkKeymapOpts (options // { inherit desc; });
  };
  mkKeymap = rhs: desc: mkKeymapWithOpts rhs desc {};
  mkLuaKeymap = rhs: desc: mkLuaKeymapWithOpts rhs desc {};

  renderKeymaps = table:
    let
      renderModeKeymaps = mode: modeKeymaps:
        let
          m = builtins.toJSON mode;
        in
        builtins.concatStringsSep "\n"
          (lib.mapAttrsToList
            (lhs: keymap:
              let
                l = builtins.toJSON lhs;
                rhs = serializeLuaExpression keymap.rhs;
                opts = serializeLuaValue keymap.opts;
              in
            ''vim.keymap.set(${m}, ${l}, ${rhs}, ${opts})'')
            modeKeymaps);
    in
    builtins.concatStringsSep "\n" (lib.mapAttrsToList renderModeKeymaps table);
in
{
  config.module-nvim.init = lib.mkOrder 500 (renderKeymaps config.module-nvim.keymaps);
  config.module-nvim.keymaps = default;
  options.module-nvim.keymaps = lib.mkOption {
    type = lib.types.attrsOf modeKeymapsType;
    default = {};
  };
}
