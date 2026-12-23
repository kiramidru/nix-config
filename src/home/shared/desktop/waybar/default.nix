_: {
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings.mainBar = {
      position = "top";
      layer = "top";
      fixed-center = true;
      margin-top = 8;
      margin-left = 8;
      margin-right = 8;
      spacing = 8;

      modules-left = [
        "clock"
        "hyprland/workspaces"
        "tray"
      ];

      modules-center = [ "hyprland/window" ];

      modules-right = [
        "custom/swaync"
        "group/controls"
        "battery"
        "custom/power"
      ];

      "clock" = {
        interval = 1;
        format = " {:%I:%M %p}";
        format-alt = " {:%A, %d %B, %Y}";
        tooltip = false;
      };

      "hyprland/workspaces" = {
        enable-bar-scroll = false;
        all-outputs = true;
        format = "{icon}";
        format-icons = {
          "1" = "፩";
          "2" = "፪";
          "3" = "፫";
          "4" = "፬";
          "5" = "፭";
          "6" = "፮";
          "7" = "፯";
          "8" = "፰";
          "9" = "፱";
          "10" = "፲";
        };

        persistent-workspaces = {
          "1" = [ ];
          "2" = [ ];
          "3" = [ ];
          "4" = [ ];
          "5" = [ ];
        };
      };

      "tray" = {
        icon-size = 20;
        spacing = 8;
        show-passive-items = true;
      };

      "hyprland/window" = {
        format = "{title}";
        max-length = 60;
        separate-outputs = true;
        tooltip = false;
      };

      "custom/swaync" = {
        exec = "swaync-client -swb";
        return-type = "json";
        format = "{text} {icon}";
        format-icons = {
          notification = "";
          none = "";
          dnd-notification = "";
          dnd-none = "";
          inhibited-notification = "";
          inhibited-none = "";
          dnd-inhibited-notification = "";
          dnd-inhibited-none = "";
        };
        on-click = "swaync-client -t";
        on-click-right = "swaync-client -d";
      };

      "group/controls" = {
        orientation = "horizontal";
        modules = [
          "pulseaudio"
          "network"
        ];
      };

      "pulseaudio" = {
        format = "{icon} {volume}%";
        format-muted = "󰖁 Muted";
        format-icons = {
          bluetooth = "󰂰";
          default = [
            ""
            ""
            "󰕾"
            ""
          ];
        };
        scroll-step = 5;
        tooltip-format = "{icon} {desc}";
        on-click = "setsid foot --title 'Volume Mixer' pulsemixer";
        on-click-right = "pavucontrol -t 3";
      };

      "network" = {
        # Leave interface unset so Waybar follows the default route.
        format = "{icon} {ifname}";
        format-wifi = "{icon} {essid}";
        format-ethernet = "󰈀 Ethernet";
        format-disconnected = "󰤮";
        format-icons = {
          default = [
            "󰤟"
            "󰤢"
            "󰤥"
            "󰤨"
          ];
        };
        interval = 1;
        on-click = "setsid foot --title 'Impala' impala";
      };

      "battery" = {
        states = {
          warning = 30;
          critical = 15;
        };
        format = "{icon} {capacity}%";
        format-charging = " {capacity}%";
        format-plugged = "󱘖 {capacity}%";
        format-full = "{icon} Full";
        format-icons = [
          "󰂎"
          "󰁺"
          "󰁻"
          "󰁼"
          "󰁽"
          "󰁾"
          "󰁿"
          "󰂀"
          "󰂁"
          "󰂂"
          "󰁹"
        ];
        tooltip-format = "{timeTo} {power}W";
        on-click-right = "wlogout";
      };

      "custom/power" = {
        format = "⏻";
        on-click = "wlogout";
        tooltip = false;
      };
    };
  };
}
