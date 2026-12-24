{ lib, host, ... }:
let
  root = {
    type = "filesystem";
    format = "ext4";
    mountpoint = "/";
    mountOptions = [ "noatime" ];
  };
in
{
  disko.devices.disk.main = {
    type = "disk";
    device = host.disk;
    content = {
      type = "gpt";
      partitions = {
        ESP = {
          size = "1G";
          type = "EF00";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = [ "fmask=0077" "dmask=0077" ];
          };
        };
        swap = {
          size = host.swapSize or "16G";
          content = {
            type = "swap";
            discardPolicy = "both";
            # encrypted install: new random key every boot, so no hibernation
            randomEncryption = host.encrypt;
            resumeDevice = !host.encrypt;
          };
        };
        root = {
          size = "100%";
          content =
            if host.encrypt then {
              type = "luks";
              name = "cryptroot";
              settings.allowDiscards = true;
              content = root;
            } else root;
        };
      };
    };
  };
}
