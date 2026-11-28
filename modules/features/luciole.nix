{ inputs, ... }: {
  
  flake.modules.nixos.luciole = {
    imports = [ inputs.luciole.nixosModules.default ];

    programs.luciole.enable = true;
    services.gvfs.enable = true;

    xdg.mime.defaultApplications = {
      "inode/directory" = "dev.noctalia.luciole.desktop";
    };

    xdg.portal.config.umbriel."org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
  };
}
