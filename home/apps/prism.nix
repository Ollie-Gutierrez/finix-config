{
  pkgs,
  username,
  ...
}:
{
  hjem.users.${username}.packages = [
    (pkgs.prismlauncher.override {
      jdks = with pkgs.graalvmPackages; [
        graalvm-oracle
      ];

      additionalPrograms = with pkgs; [
        glfw3-minecraft
      ];
    })
  ];
}
