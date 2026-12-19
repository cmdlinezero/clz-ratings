with import <nixpkgs> {};

let
  # External Script: This reads './dev.kdl' and puts it into a binary named 'dev-zellij'
  scriptZellijLayout = pkgs.writeText "dev.kdl" (builtins.readFile ./dev.kdl);

  zellijConfig = pkgs.writeText "config.kdl" ''
    default_mode "normal"
  '';

  zellijLayout = pkgs.writeShellScriptBin "dev-zellij" ''
    ${pkgs.zellij}/bin/zellij \
      --config ${zellijConfig} \
      --layout ${scriptZellijLayout}
  '';
in
pkgs.mkShell {
  name = "hugo-dev";

  nativeBuildInputs = with pkgs; [
    go
    nodejs_22
    hugo
    tree
    zellij                         # zellij support
    zellijLayout                   # zellij layout definition
  ];

  LANGUAGE     = "Hugo";
  VERSION      = "hugo version";

  shellHook = ''
    # Optional: Script environment start up
    echo "Welcome to $LANGUAGE Development Environment"
    $VERSION
    # Set a layout using Zellij
    exec dev-zellij
  '';
}
