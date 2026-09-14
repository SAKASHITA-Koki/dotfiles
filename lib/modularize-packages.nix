packages:
{ pkgs, ... }:
{
  home.packages = map (name: pkgs.${name}) packages;
}
