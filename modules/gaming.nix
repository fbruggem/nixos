{pkgs, ...}: {
  programs.steam.enable = true;
  hardware.steam-hardware.enable = true;
  hardware.xone.enable = true;

  # NixOS blocks these by default, so the host is never discovered on the LAN
  # and Remote Play has to be toggled by hand to force a re-bind.
  # remotePlay: TCP 27036-27037, UDP 10400-10401 + 27031-27035.
  programs.steam.remotePlay.openFirewall = true;
  # localNetworkGameTransfers: TCP 27040, UDP 27036 (LAN depot transfers).
  programs.steam.localNetworkGameTransfers.openFirewall = true;
}
