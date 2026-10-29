{
  flake.modules.homeManager.eddie =
    { pkgs, ... }:
    {
      programs.keepassxc = {
        enable = true;
        # Remove the 'settings' block completely so 
        # KeePassXC can write to its config natively.
      };

      home.file.".config/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json".source =
        "${pkgs.keepassxc}/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json";

      home.packages = with pkgs; [
        syncthingtray
      ];
    };
}
