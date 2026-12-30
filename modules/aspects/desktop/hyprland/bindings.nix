{
  den.aspects.hyprland.homeManager =
    { pkgs, ... }:
    {
      wayland.windowManager.hyprland = {
        extraConfig = ''
          local mod = "SUPER"

          hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd("${pkgs.foot}/bin/foot"))
          hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd("${pkgs.fuzzel}/bin/fuzzel"))
          hl.bind(mod .. " + E", hl.dsp.exec_cmd("${pkgs.yazi}/bin/yazi"))
          hl.bind(mod .. " + C", hl.dsp.window.close())
          hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
          hl.bind(mod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }))

          for key, direction in pairs({ H = "left", J = "down", K = "up", L = "right" }) do
            hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = direction }))
            hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = direction }))
          end

          for i = 0, 9 do
            hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }))
            hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
          end

          hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
          hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

          hl.bind("Print", hl.dsp.exec_cmd("${pkgs.grimblast}/bin/grimblast copysave screen"))
          hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("${pkgs.grimblast}/bin/grimblast copysave area"))

          hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("${pkgs.wireplumber}/bin/wpctl set-volume --limit 1.0 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
          hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("${pkgs.wireplumber}/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
          hl.bind("XF86AudioMute", hl.dsp.exec_cmd("${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
          hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
          hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("${pkgs.brightnessctl}/bin/brightnessctl --class=backlight --min-value=1 set +5%"), { locked = true, repeating = true })
          hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("${pkgs.brightnessctl}/bin/brightnessctl --class=backlight --min-value=1 set 5%-"), { locked = true, repeating = true })
          hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("${pkgs.playerctl}/bin/playerctl play-pause"), { locked = true })
          hl.bind("XF86AudioNext", hl.dsp.exec_cmd("${pkgs.playerctl}/bin/playerctl next"), { locked = true })
          hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("${pkgs.playerctl}/bin/playerctl previous"), { locked = true })
        '';
      };
    };
}
