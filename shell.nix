let
  pins = import ./npins;
  pkgs = import pins.nixpkgs {
    config = { };
    overlays = [ ];
  };
in
pkgs.mkShell {
  name = "hcvst-labs-devshell";
  packages = with pkgs; [
    nix-output-monitor
    nixfmt-rfc-style
    nixd
    npins
    opentofu
  ];
}
