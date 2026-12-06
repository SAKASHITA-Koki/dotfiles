{ lib, ... }:
{
  luaValueType = lib.types.oneOf
    with lib.types; [
      bool
      int
      float
      str
      (listOf luaValueType)
      (attrOf luaValueType)
    ];

  serializeLuaValue = value:
    if builtins.isString value
    then builtins.toJSON value
    else if builtins.isAttrs value
    then "{ ${
      builtins.concatStringsSep ", "
        (builtins.attrValues (builtins.mapAttrs
          (name: value: "[${builtins.toJSON name}] = ${serializeLuaValue value}")
          value))
    } }"
    else if builtins.isList value
    then "{ ${
      builtins.concatStringsSep ", " (map serializeLuaValue value)
    } }"
    else if builtins.isBool value
    then if value then "true" else "false"
    else if builtins.isInt value || builtins.isFloat value
    then toString value
    else throw "Unsupported Lua value";


  luaExpressionType = lib.types.coercedTo
    lib.types.str
    toLuaExpression
    (lib.types.submodule {
      options = {
        type = lib.mkOption {
          type = lib.types.enum [ "string" "literal" ];
          default = "string";
        };
        value = lib.types.str;
      };
    });
  mkLuaExpression = value: type: { inherit value type; };
  toLuaExpression = value: { type = "string"; value = value; };
  serializeLuaExpression = value:
    if value.type == "string"
    then builtins.toJSON value.value
    else value.value;
}
