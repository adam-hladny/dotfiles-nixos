{ pkgs, ... }:

{
  programs.sway = {
    enable = true;
    package = pkgs.swayfx;
    wrapperFeatures.gtk = true;
  };

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd sway";
      user = "greeter";
    };
  };

  fonts.packages = with pkgs; [
    dejavu_fonts
    noto-fonts
  ];

  environment.systemPackages = with pkgs; [
    alacritty
    rofi
    git
    vim
    librewolf
    firefox
  ];
}

  
