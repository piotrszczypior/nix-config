{ ... }:
{
  networking.networkmanager.ensureProfiles.profiles.tuwien-vpn = {
    connection = {
      id = "TU Wien VPN";
      type = "vpn";
      autoconnect = false;
    };
    vpn = {
      service-type = "org.freedesktop.NetworkManager.openconnect";
      gateway = "vpn.tuwien.ac.at";
      protocol = "anyconnect";
      useragent = "AnyConnect";
    };
    ipv4.method = "auto";
    ipv6.method = "auto";
  };
}
