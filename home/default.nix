{ pkgs, ... }:

{
	home.username = "adam";
	home.homeDirectory = "/home/adam";
	home.stateVersion = "26.11";

	programs.home-manager.enable = true;
	
	home.file = {
		".bashrc".source = ../config/bash/.bashrc;
		".bash_profile".source = ../config/bash/.bash_profile;
	};

	xdg.configFile = {
		"alacritty".source = ../config/alacritty;
		"fastfetch".source = ../config/fastfetch;
		"environment.d/gtk.conf".source = ../config/gtk/environment.d/gtk.conf;
		"gtk-2.0".source = ../config/gtk/gtk-2.0;
		"gtk-3.0".source = ../config/gtk/gtk-3.0;
		"gtk-4.0".source = ../config/gtk/gtk-4.0;
		"rofi".source = ../config/rofi;
		"sway".source = ../config/sway;
		"swaync".source = ../config/swaync;
		"vim".source = ../config/vim;
		"waybar".source = ../config/waybar;
	};
}
