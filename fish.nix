{ pkgs, ... }:

{
    # Fish Shell
  programs.fish = {
  enable = true;

    interactiveShellInit = ''
      # Run zoxide init
      ${pkgs.zoxide}/bin/zoxide init fish | source

      # Remove fish greeting
      functions -e fish_greeting 2>/dev/null
      function fish_greeting; end
    '';

  shellAliases = {
    # Nix Aliases
    sudo   = "doas";
    snrs   = "sudo nixos-rebuild switch";
    snrt   = "sudo nixos-rebuild test";
    # Shell Conveniences
    cd     = "z";
    nano   = "micro";
    # Distrobox
    arch   = "distrobox enter arch";
    fedora = "distrobox enter fedora";
    kali   = "distrobox enter kali";
    ubuntu = "distrobox enter ubuntu";
    };
  };
}
