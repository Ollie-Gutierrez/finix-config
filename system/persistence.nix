{
  environment.persistence = {
    path = "/persist";

    entries = [
      "/etc/nixos"
      "/var/lib/iwd"
      "/var/lib/fwupd"
      "/var/lib/sbctl"
      "/var/log"
      "f:/etc/machine-id"
      "f:/etc/adjtime"
    ];

    users.aecyr = [
      "doc"
      "mus"
      "img"
      "prj"
      "vid"
      "wrk"
      ".config"
      ".local"
      ".cache"
      ".claude"
      ".gnupg"
      ".ssh"
      ".mullvad"
      ".var"
      "f:.bash_history"
      "f:.cd_history"
      "f:.gitconfig"
    ];
  };
}
