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

  environment.systemPackages = with pkgs; [
    # Apps
    ghostty
    spotify

    # CLI
    zellij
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

    # Nix
    nil # nix language server
    alejandra

    # C / systems programming
    claude-code
    man-pages
    man-pages-posix
    clang
    clang-tools # clangd
    cargo
    gdb
  ];
}
