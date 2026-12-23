_: {
  disko.devices.disk.main = {
    type = "disk";
    # Confirm this still identifies the intended OS disk before installing.
    device = "/dev/disk/by-id/wwn-0x60022480dd0a5bcb1e612aea7f03f29a";
    content = {
      type = "gpt";
      partitions = {
        ESP = {
          size = "512M";
          type = "EF00";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = [ "fmask=0077" "dmask=0077" ];
          };
        };
        root = {
          size = "100%";
          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
          };
        };
      };
    };
  };
}
