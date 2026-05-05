{
  pkgs,
  username,
  ...
}: {
  hjem.users.${username} = {
    packages = [
      pkgs.direnv
      pkgs.nix-direnv
    ];

    xdg.config.files."direnv/direnvrc".text = ''
      # Load nix-direnv if installed
      source ${pkgs.nix-direnv}/share/nix-direnv/direnvrc

      # Load user direnvrc if present
      if [[ -f "$HOME/.direnvrc" ]]; then
        source "$HOME/.direnvrc"
      fi
    '';
  };
}
