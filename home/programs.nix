{
  pkgs,
  username,
  ...
}:
{
  hjem.users.${username}.packages = with pkgs; [
    lf
    fd
    fzf
    gh
    microfetch
    ripgrep
    tree
    claude-code

    neuswc
    neumenu
    swall
    swiv
    mojito
    mullvad-browser
  ];
}
