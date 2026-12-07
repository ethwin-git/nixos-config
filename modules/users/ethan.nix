{ config, ... }:
let
  hmModules = config.flake.modules.homeManager;
  nixos = config.flake.modules.nixos;
in

{
  flake.modules.nixos.ethan = { pkgs, ... }: {
        
    users.users.ethan = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      shell = pkgs.zsh;
      packages = with pkgs; [
        tree
        unzip
        zip
        bat
        vlc
        bitwarden-desktop
        kdePackages.kdenlive
      ];
    };

    home-manager.users.ethan = {
      home.stateVersion = "26.05";
      imports = with hmModules; [
        git
        easyeffects
        bibata-cursors
        helix
        zsh
        fastfetch
        kitty
        starship
        pwvucontrol
        ssh
        zen-browser
        noctalia
        umbriel
        prismlauncher
        nixcord
        elite-dangerous
        default-apps
        game-launchers
      ];
    };
  };
}
