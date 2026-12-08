{ pkgs, lib, ...}: 
{
  time.timeZone="America/New_York";
  i18n.defaultLocale="en_US.UTF-8";
  users.users.nate = {
	  isNormalUser = true;
      extraGroups = [ "wheel" ];
      openssh.authorizedKeys.keys = [
		"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPsgcYRKRS4Z/YOS/arzLFaqJkbXhvdPLbv/dwanrHH4 nate@x1nano" # x1nano laptop
		"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFlI8r09HfhsMmQS3C6PHL5oHHaFc9Ct+TVX5wn12ezB nathaniel@salieri" # w10 desktop

      ];
    };
  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = false;
    settings.KbdInteractiveAuthentication = false;
    settings.PermitRootLogin = "no";
  };
  security.sudo.wheelNeedsPassword = lib.mkDefault true;
  environment.systemPackages = with pkgs; [
    vim
    binutils
    wget 
	busybox
	git
  ];
}
