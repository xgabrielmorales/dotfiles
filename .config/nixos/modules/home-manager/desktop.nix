{ pkgs, config, ... }:

{
  home.pointerCursor = {
    enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    dotIcons.enable = false;
  };

  xdg = {
    userDirs = {
      enable = true;
      createDirectories = true;
      setSessionVariables = true;
      desktop = null;
      music = null;
      projects = null;
      publicShare = null;
      templates = null;
    };
    mimeApps = {
      enable = true;
      defaultApplications = {
        "image/png" = "img.desktop";
        "image/jpeg" = "img.desktop";
        "image/*" = "img.desktop";
        "video/*" = "video.desktop";
        "text/*" = "text.desktop";
        "application/pdf" = "pdf.desktop";
        "application/x-extension-htm" = "zen-beta.desktop";
        "application/x-extension-html" = "zen-beta.desktop";
        "application/x-extension-shtml" = "zen-beta.desktop";
        "application/x-extension-xht" = "zen-beta.desktop";
        "application/x-extension-xhtml" = "zen-beta.desktop";
        "application/xhtml+xml" = "zen-beta.desktop";
        "text/html" = "zen-beta.desktop";
        "x-scheme-handler/about" = "zen-beta.desktop";
        "x-scheme-handler/chrome" = "zen-beta.desktop";
        "x-scheme-handler/http" = "zen-beta.desktop";
        "x-scheme-handler/https" = "zen-beta.desktop";
        "x-scheme-handler/unknown" = "zen-beta.desktop";
      };
    };
    desktopEntries = {
      "zen-beta" = {
        name = "Web Browser";
        icon = "zen-browser";
        exec = "${config.home.homeDirectory}/.local/bin/recycle zen-beta %U";
        type = "Application";
        categories = [
          "Network"
          "WebBrowser"
        ];
        mimeType = [
          "application/x-extension-htm"
          "application/x-extension-html"
          "application/x-extension-shtml"
          "application/x-extension-xht"
          "application/x-extension-xhtml"
          "application/xhtml+xml"
          "text/html"
          "x-scheme-handler/about"
          "x-scheme-handler/chrome"
          "x-scheme-handler/http"
          "x-scheme-handler/https"
          "x-scheme-handler/unknown"
        ];
      };
      "img" = {
        name = "Image Viewer";
        icon = "image-x-generic";
        exec = "${pkgs.swayimg}/bin/swayimg %F";
        type = "Application";
      };
      "pdf" = {
        name = "PDF Reader";
        icon = "x-office-document";
        exec = "${config.home.homeDirectory}/.local/bin/recycle zen-beta %u";
        type = "Application";
      };
      "text" = {
        name = "Text Editor";
        icon = "accessories-text-editor";
        exec = "${pkgs.foot}/bin/footclient ${pkgs.neovim}/bin/nvim %u";
        type = "Application";
      };
      "video" = {
        name = "Video Viewer";
        icon = "video-x-generic";
        exec = "${pkgs.mpv}/bin/mpv --player-operation-mode=pseudo-gui -- %U";
        type = "Application";
      };
      "term" = {
        name = "Terminal Emulator";
        icon = "utilities-terminal";
        exec = "${pkgs.foot}/bin/footclient -- %U";
        type = "Application";
      };
    };
  };
}
