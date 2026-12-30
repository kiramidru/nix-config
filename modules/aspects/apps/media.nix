{
  den.aspects.media.homeManager =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.vlc
        pkgs.obs-studio
        pkgs.qbittorrent
        pkgs.spotify-spotx
      ];
    };
}
