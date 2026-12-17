{ config, lib, pkgs, ... }:

{
	imports = [ ./hardware-configuration.nix ];
	
	boot.loader.grub = {
		enable = true;
		efiSupport = true;
		device = "nodev";
	};
	boot.loader.efi.canTouchEfiVariables = true;

	fileSystems = lib.genAttrs [ "/" "/home" "/nix" "/var/log" ] (_: {
		options = [ "compress=zstd" "noatime" ];
	});

	networking.hostName = "nixos";
	networking.networkmanager.enable = true;
	time.timeZone = "Europe/Bratislava";
	i18n.defaultLocale = "en_US.UTF-8";
	nix.settings.experimental-features = [ "nix-command" "flakes" ];
	zramSwap.enable = true;
	zramSwap.memoryPercent = 50;

	users.users.adam = {
		isNormalUser = true;
		extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
	};

	hardware.enableRedistributableFirmware = true;
	hardware.graphics = {
		enable = true;
		enable32Bit = true;
	};
	
	security.rtkit.enable = true;
	services.pipewire = {
		enable = true;
		alsa.enable = true;
		alsa.support32Bit = true;
		pulse.enable = true;
	};
	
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
	fonts.packages = with pkgs; [ dejavu_fonts noto-fonts ];
	
	environment.systemPackages = with pkgs; [
		alacritty
		rofi
		git
		vim
		librewolf
		firefox
	];

	system.stateVersion = "26.11";
}
