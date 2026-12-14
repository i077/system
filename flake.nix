{
  description = "My Nix configurations";

  inputs = {
    blueprint.url = "github:numtide/blueprint";
    blueprint.inputs.nixpkgs.follows = "nixpkgs";

    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-hot-pot.url = "github:shopstic/nix-hot-pot";

    # Manage macOS systems with Nix
    nix-darwin.url = "github:nix-darwin/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    # Manage Homebrew installations
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    # Homebrew taps as flake inputs
    homebrew-core = {
      url = "github:Homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:Homebrew/homebrew-cask";
      flake = false;
    };
    homebrew-sill = {
      url = "github:Saffsanity/homebrew-sill";
      flake = false;
    };
    homebrew-driceroland = {
      url = "github:driceroland/homebrew-tap";
      flake = false;
    };

    # Manage user environment with Nix
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Manage neovim config with the module system
    nixvim.url = "github:nix-community/nixvim";

    # Dev-environment stuff
    treefmt-nix.url = "github:numtide/treefmt-nix";
    devshell.url = "github:numtide/devshell";

    # Regularly updated nix-index database (for bin/,)
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    # Sliding window manager
    omniwm.url = "github:mst-mkt/omniwm.nix";
    omniwm.inputs.nixpkgs.follows = "nixpkgs";

    sonora.url = "github:sonorahq/sonora/stable";
  };

  nixConfig = {
    substituters = [
      "https://i077.cachix.org"
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
    ];
    trusted-public-keys = [
      "i077.cachix.org-1:v28tOFUfUjtVXdPol5FfEO/6wC/VKWnHkD32/aMJJBk="
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  outputs = inputs:
    inputs.blueprint {
      inherit inputs;
      nixpkgs.config.allowUnfree = true;
    };
}
