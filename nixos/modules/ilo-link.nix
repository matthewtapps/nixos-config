{ ... }:

let
  iface = "eno1";

  baruk = "10.42.0.1";
  ilo = "10.42.0.5";
in

{
  networking.interfaces.${iface} = {
    useDHCP = false;
    ipv4.addresses = [
      {
        address = baruk;
        prefixLength = 24;
      }
    ];
  };

  networking.firewall.extraCommands = ''
    iptables -A FORWARD -o ${iface} -j DROP
    iptables -A FORWARD -i ${iface} -j DROP
  '';

  environment.etc."ilo-link.info".text = ''
    baruk ${iface}: ${baruk}/24
    ilo dedicated port: ${ilo}/24
  '';
}
