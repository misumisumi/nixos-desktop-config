{
  pkgs,
  config,
  getEncryptFile,
  ...
}:
{
  home.packages = with pkgs; [
    moonlight-qt
    mosh # Mobile Shell
  ];
  xresources = {
    extraConfig = "Xft.dpi:100";
  };
  xdg.configFile = {
    "qtile/local_config.py".source = ./qtile/local_config.py;
  };
  sops.secrets = {
    "desktops" = {
      path = "${config.home.homeDirectory}/.ssh/conf.d/hosts/desktops";
      sopsFile = getEncryptFile "pkgs/ssh/desktops";
      format = "binary";
    };
    "univ" = {
      path = "${config.home.homeDirectory}/.ssh/conf.d/hosts/univ";
      sopsFile = getEncryptFile "pkgs/ssh/univ";
      format = "binary";
    };
    "homelab" = {
      path = "${config.home.homeDirectory}/.ssh/conf.d/hosts/homelab";
      sopsFile = getEncryptFile "pkgs/ssh/homelab";
      format = "binary";
    };
  };
}
