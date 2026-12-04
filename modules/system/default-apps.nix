{
  flake.modules.homeManager.default-apps = {
    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "video/mp4" = "vlc.desktop";
        "video/x-matroska" = "vlc.desktop";
        "video/webm" = "vlc.desktop";
        "video/quicktime" = "vlc.desktop";
        "video/x-msvideo" = "vlc.desktop";
        "video/mpeg" = "vlc.desktop";
        "video/ogg" = "vlc.desktop";
        "video/3gpp" = "vlc.desktop";
      };
    };
  };
}
