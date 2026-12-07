{
  flake.modules.homeManager.game-launchers = { pkgs, ... }: {
    home.packages = with pkgs; [
      faugus-launcher
    ];
  };
}
