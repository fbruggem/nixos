# System packages, unfree allowance, and nix-ld (so LazyVim/Mason binaries run).
{
  pkgs,
  inputs,
  ...
}: {
  nixpkgs.config.allowUnfree = true;

  # nix-ld provides a standard dynamic linker so prebuilt binaries (e.g. the
  # tools Mason downloads for Neovim) run on NixOS. This is what makes the
  # LazyVim setup "just work" here.
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      openssl
    ];
  };

  documentation.dev.enable = true;

  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = ["fbruggem"];

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true; # also provides virt-install
  users.users.fbruggem.extraGroups = ["libvirtd"];

  environment.systemPackages = with pkgs; [
    # Apps
    virt-viewer
    ghostty
    lmstudio
    tmux
    kicad
    fstl
    btop
    eza
    bat
    fd
    fzf
    # Editor + CLI
    neovim
    fzf
    ripgrep
    xclip
    tree-sitter
    nodejs
    nil # nix language server
    busybox
    spotify

    # C / systems programming
    man-pages
    man-pages-posix
    clang
    clang-tools # clangd
    cargo
    gdb

    claude-code
    bundletool
    alejandra
  ];
}
