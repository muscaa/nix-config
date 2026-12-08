{
  inputs = {
    # nixos
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # nix-darwin
    # TODO

    # nix
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
    wrappers.url = "github:BirdeeHub/nix-wrapper-modules";

    # system
    # mt7927.url = "github:cmspam/mt7927-nixos";
    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter/cachix";
    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    luciole.url = "github:noctalia-dev/luciole/cachix";

    # apps
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake
      {
        inherit inputs;
      }
      {
        imports = [ ./core ];
      };
}
