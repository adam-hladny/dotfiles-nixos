{ ... }:

{
	imports = [ 
		./hardware-configuration.nix
		./modules/boot.nix
		./modules/hardware.nix
		./modules/packages.nix
		./modules/gaming.nix
	];

	networking.hostName = "nixos";
	networking.networkmanager.enable = true;
	time.timeZone = "Europe/Bratislava";
	i18n.defaultLocale = "en_US.UTF-8";
	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	users.users.adam = {
		isNormalUser = true;
		extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
	};

	system.stateVersion = "26.11";
}
