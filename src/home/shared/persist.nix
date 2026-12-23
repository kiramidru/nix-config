_: {
  home.persistence."/persist" = {
    directories = [
      "nix-config"
      "projects"

      "Downloads"
      "Documents"
      "Games"
      "Music"
      "Pictures"

      ".local/share/devenv"
      ".local/share/fish"
      ".local/share/keyrings"
      ".local/share/nvim"
      ".local/state/nvim"
      ".local/share/TelegramDesktop"
      ".local/share/godot"
      ".local/share/qBittorrent"
      ".local/state/wireplumber"

      ".config/blender"
      ".config/spotify"
      ".config/discord"
      ".config/godot"
      ".config/obsidian"
      ".config/qBittorrent"

      ".cache/nix"
      ".cache/spotify"
      ".cache/blender"

      ".cargo"
      ".rustup"
      ".ssh"
      ".librewolf"
      ".pi"
      ".minecraft"
      ".tlauncher"
      ".config/unity3d/Studio MDHR/Cuphead"
      "go"

      # Steam
      ".local/share/Steam"
      ".local/share/vulkan"
      ".cache/mesa_shader_cache"
      ".cache/nvidia"
      ".steam"
    ];
  };
}
