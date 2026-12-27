# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, zen-browser, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  hardware.graphics.enable = true; # raylib icin

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Istanbul";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "uk_UA.UTF-8";
    LC_IDENTIFICATION = "uk_UA.UTF-8";
    LC_MEASUREMENT = "uk_UA.UTF-8";
    LC_MONETARY = "uk_UA.UTF-8";
    LC_NAME = "uk_UA.UTF-8";
    LC_NUMERIC = "uk_UA.UTF-8";
    LC_PAPER = "uk_UA.UTF-8";
    LC_TELEPHONE = "uk_UA.UTF-8";
    LC_TIME = "uk_UA.UTF-8";
  };

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Minimal GNOME
  services.gnome.core-apps.enable = false;
  services.gnome.localsearch.enable = false;
  services.gnome.tinysparql.enable = false;
  services.gnome.gnome-remote-desktop.enable = false;
  services.gnome.rygel.enable = false;
  services.gnome.gnome-user-share.enable = false;
  services.gnome.gnome-browser-connector.enable = false;
  services.gnome.gnome-initial-setup.enable = false;
  environment.gnome.excludePackages = with pkgs; [ gnome-tour gnome-user-docs ];

  # Mango
  programs.mango.enable = true;
  security.pam.services.swaylock = {};
  services.udev.packages = [ pkgs.brightnessctl ];

  # Steam
  programs.steam.enable = true; 
  
  # Rust
  environment.variables.RUST_SRC_PATH="${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";

  # Dark theme
  programs.dconf.profiles.user.databases = [{
    settings."org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Adwaita-dark";
    };
  }];

  # Dotfiles
  environment.etc."mango/config.conf".text = ''
      exec_once=waybar
      exec_once=swaybg -i ${./wallpaper.jpg} -m fill
      exec_once=wlsunset -l 39.9 -L 32.9 -t 3000 -T 5500

      tag_num=10
      tag_rule=id:*,layout_name:dwindle

      animations=1
      animation_type_open=slide
      animation_type_close=slide
      animation_fade_in=0
      animation_fade_out=0
      animation_duration_open=150
      animation_duration_close=150
      animation_duration_move=150
      animation_duration_tag=150

      gap_inner_horizontal=0
      gap_inner_vertical=0
      gap_outer_horizontal=0
      gap_outer_vertical=0

      bind=SUPER,Return,spawn,kitty
      bind=SUPER,s,spawn,fuzzel
      bind=SUPER,d,spawn,emacs
      bind=SUPER,z,spawn,zen-beta
      bind=SUPER,e,spawn,nautilus
      bind=SUPER,q,killclient,
      bind=SUPER+SHIFT,e,quit,
      bind=SUPER+SHIFT,x,spawn,swaylock
      bind=SUPER+SHIFT,t,toggle_trackpad_enable,

      bind=NONE,XF86AudioRaiseVolume,spawn,wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+
      bind=NONE,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
      bind=NONE,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
      bind=NONE,XF86MonBrightnessUp,spawn,brightnessctl set 5%+
      bind=NONE,XF86MonBrightnessDown,spawn,brightnessctl set 5%-

      mousebind=SUPER,btn_left,moveresize,curmove
      mousebind=SUPER,btn_right,moveresize,curresize

      bind=SUPER,f,togglefullscreen,
      bind=SUPER,m,togglefloating,

      bind=SUPER,h,focusdir,left
      bind=SUPER,j,focusdir,down
      bind=SUPER,k,focusdir,up
      bind=SUPER,l,focusdir,right

      bind=SUPER+SHIFT,h,move_client,left
      bind=SUPER+SHIFT,j,move_client,down
      bind=SUPER+SHIFT,k,move_client,up
      bind=SUPER+SHIFT,l,move_client,right

      bind=SUPER,1,view,1,0
      bind=SUPER,2,view,2,0
      bind=SUPER,3,view,3,0
      bind=SUPER,4,view,4,0
      bind=SUPER,5,view,5,0
      bind=SUPER,6,view,6,0
      bind=SUPER,7,view,7,0
      bind=SUPER,8,view,8,0
      bind=SUPER,9,view,9,0
      bind=SUPER,0,view,10,0

      bind=SUPER+SHIFT,1,tagsilent,1
      bind=SUPER+SHIFT,2,tagsilent,2
      bind=SUPER+SHIFT,3,tagsilent,3
      bind=SUPER+SHIFT,4,tagsilent,4
      bind=SUPER+SHIFT,5,tagsilent,5
      bind=SUPER+SHIFT,6,tagsilent,6
      bind=SUPER+SHIFT,7,tagsilent,7
      bind=SUPER+SHIFT,8,tagsilent,8
      bind=SUPER+SHIFT,9,tagsilent,9
      bind=SUPER+SHIFT,0,tagsilent,10

      bind=NONE,Print,spawn,screenshot
      axisbind=SUPER,UP,spawn_shell,pgrep -x woomer || woomer
      monitor_rule=name:^HDMI-A-1$,width:1920,height:1080,refresh:60,x:0,y:0,scale:1,rr:0
      monitor_rule=name:^eDP-1$,width:1920,height:1080,refresh:60,x:1920,y:0,scale:1,rr:0
      trackpad_natural_scrolling=0

      # Kenarliklar
      border_px=2
      border_color=0x222222ff
      focus_color=0x285577ff
      urgent_color=0x900000ff

      # i3 tarzi baslik cubuklari (Tsoding / i3 varsayilan renkleri)
      always_show_group_bar=1
      group_bar_close_button_enable=0
      group_bar_decorate_font_desc=Iosevka 10
      group_bar_decorate_focus_bg_color=0x285577ff
      group_bar_decorate_focus_fg_color=0xffffffff
      group_bar_decorate_bg_color=0x222222ff
      group_bar_decorate_fg_color=0x888888ff
      group_bar_decorate_border_width=0
      group_bar_decorate_corner_radius=0

      # Super+hjkl monitorler arasi da gecsin, Super+Shift+hjkl monitorler arasi tasisin
      focus_cross_monitor=1
      exchange_cross_monitor=1

      # Pencere bilgisi ve config yenileme
      bind=SUPER,w,spawn,mango-titlebar-toggle
      bind=SUPER+SHIFT,w,spawn,mango-wininfo
      bind=SUPER+SHIFT,r,reload_config
  '';
  systemd.user.tmpfiles.rules = [ "L+ %h/.config/mango/config.conf - - - - /etc/mango/config.conf" ];

  environment.etc."xdg/waybar/config.jsonc".text = ''
      {
          "position": "bottom",
          "modules-left": ["mango/workspaces"],
          "modules-center": ["clock"],
          "modules-right": ["cpu", "custom/sep", "memory", "custom/sep", "network", "custom/sep", "pulseaudio", "custom/sep", "battery"],

          "mango/workspaces": {
              "hide-empty": true,
              "on-click": "activate"
          },
          "clock": {
              "format": "{:%d.%m.%Y %H:%M}",
              "tooltip": false
          },
          "custom/sep": {
              "format": "|",
              "tooltip": false
          },
          "cpu": {
              "format": "CPU: {usage}%",
              "tooltip": false
          },
          "memory": {
              "format": "RAM: {used:0.1f}G/{total:0.1f}G",
              "tooltip": false
          },
          "network": {
              "format-wifi": "{essid} {signalStrength}%",
              "format-ethernet": "eth",
              "format-disconnected": "offline",
              "tooltip": false
          },
          "pulseaudio": {
              "format": "vol {volume}%",
              "format-muted": "vol muted",
              "tooltip": false
          },
          "battery": {
              "bat": "BAT0",
              "format": "bat {capacity}%",
              "format-charging": "bat {capacity}% +",
              "tooltip": false
          }
      }
  '';

  environment.etc."xdg/waybar/style.css".text = ''
      * {
          font-family: monospace;
          font-size: 13px;
          border: none;
          border-radius: 0;
          min-height: 0;
      }

      window#waybar {
          background: #000000;
          color: #ffffff;
      }

      #workspaces button {
          padding: 0 6px;
          color: #888888;
          background: transparent;
      }

      #workspaces button.active {
          color: #ffffff;
          background: #333333;
      }

      #workspaces button.urgent {
          color: #ff5555;
      }

      #clock, #cpu, #memory, #network, #pulseaudio, #battery {
          padding: 0 8px;
      }

      #custom-sep {
          color: #555555;
      }
  '';

  environment.etc."xdg/fuzzel/fuzzel.ini".text = ''
      [main]
      font=sans-serif:size=10

      [colors]
      background=1e1e1eff
      text=bbbbbbff
      prompt=888888ff
      placeholder=666666ff
      input=eeeeeeff
      match=c66b25ff
      selection=2e2e2eff
      selection-text=ffffffff
      selection-match=c66b25ff
      border=c66b25ff

      [border]
      width=4
      radius=0
  '';

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };

  programs.direnv = {
    enable = true; 
    nix-direnv.enable = true; 
  }; 

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."mefesarac" = {
    isNormalUser = true;
    description = "mefesarac";
    extraGroups = [ "networkmanager" "wheel" "video" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  nixpkgs.config.allowUnfree = true; 

  # Install firefox.
  # programs.firefox.enable = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
# List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
     vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
     wget
     kitty
     fuzzel
     waybar
     nautilus
     swaylock
     brightnessctl
     wireplumber
     wlsunset
     swaybg
     tdf
     glow
     glibcInfo
     man-pages
     onlyoffice-desktopeditors
     # zoom
     htop-vim
     pkgs.zed-editor
     
     # Rust 
     rustc
     cargo
     rust-analyzer
     rustfmt
     clippy
     
     chromium
     
     (woomer.overrideAttrs (old: {
       # spotlight while holding F instead of Ctrl
       postPatch = (old.postPatch or "") + ''
         substituteInPlace src/main.rs \
           --replace-fail "rl.is_key_down(KeyboardKey::KEY_LEFT_CONTROL) || rl.is_key_down(KeyboardKey::KEY_RIGHT_CONTROL)" "rl.is_key_down(KeyboardKey::KEY_F)" \
           --replace-fail "rl.is_key_pressed(KeyboardKey::KEY_LEFT_CONTROL)" "rl.is_key_pressed(KeyboardKey::KEY_F)" \
           --replace-fail "rl.is_key_pressed(KeyboardKey::KEY_RIGHT_CONTROL)" "false"
       '';
     }))
     (writeShellApplication {
       name = "screenshot";
       runtimeInputs = [ grim slurp wayfreeze wl-clipboard coreutils ];
       text = ''
         dir="$HOME/Pictures/Screenshots"
         mkdir -p "$dir"
         file="$dir/$(date +%Y%m%d-%H%M%S).png"
         pipe=$(mktemp -u)
         mkfifo "$pipe"
         wayfreeze --after-freeze-timeout 100 --after-freeze-cmd "echo > $pipe" &
         wf=$!
         trap 'kill "$wf" 2>/dev/null; rm -f "$pipe"' EXIT
         read -r < "$pipe"
         geom=$(slurp -d) || exit 0
         grim -g "$geom" "$file"
         wl-copy --type image/png < "$file"
       '';
     })
     unzip
     gcc
     cmatrix
     fastfetch
     git
     gh
     keyd # Remapping daemon
     claude-code
     zen-browser.packages.${pkgs.system}.default 
     # Doom Emacs
     emacs-pgtk
     ripgrep
     fd
     shellcheck
     bluetui # Bluetooth TUI
     (writeShellApplication {
       name = "mango-titlebar-toggle";
       runtimeInputs = [ coreutils ];
       text = ''
         # Baslik cubuklari kapaliysa bu dosya vardir
         state="$XDG_RUNTIME_DIR/mango-titlebar-off"
         if [ -e "$state" ]; then
           mmsg dispatch setoption,always_show_group_bar,1 >/dev/null
           rm -f "$state"
         else
           mmsg dispatch setoption,always_show_group_bar,0 >/dev/null
           touch "$state"
         fi
       '';
     })
     (writeShellApplication {
       name = "mango-wininfo";
       runtimeInputs = [ jq fuzzel procps coreutils ];
       text = ''
         # Tekrar basilirsa kapat
         if pkill -x fuzzel; then exit 0; fi

         c=$(mmsg get focusing-client) || exit 0
         [ -n "$c" ] || exit 0

         mon=$(jq -r '.monitor' <<<"$c")
         m=$(mmsg get monitor "$mon")

         text=$(jq -r '"\(.appid): \(.title)" | if length > 80 then .[0:77] + "..." else . end' <<<"$c")
         len=$(printf '%s' "$text" | wc -m)

         # Pencerenin sol ust kosesi (monitore gore) + biraz iceride
         x=$(( $(jq '.x' <<<"$c") - $(jq '.x' <<<"$m") + 12 ))
         y=$(( $(jq '.y' <<<"$c") - $(jq '.y' <<<"$m") + 12 ))

         timeout 3 fuzzel --dmenu --prompt-only "$text" \
           --output "$mon" --anchor top-left --x-margin "$x" --y-margin "$y" \
           --width "$((len + 2))" --no-icons \
           --background-color 285577ff --text-color ffffffff --prompt-color ffffffff --font "Iosevka:size=10" \
           --input-color ffffffff --border-color 4c7899ff --border-width 1 --border-radius 0 \
           </dev/null >/dev/null || true
       '';
     })
  ];

  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.symbols-only
  ];

 	services = {
		keyd = {
			enable = true; 
			keyboards.default = {
				ids = [ "*" ]; 
				settings.main = {
					capslock = "esc";
					# rightalt = "capslock"; 
					rightalt = "backspace"; 
					backspace = "capslock"; 
					# leftcontrol = "wakeup"; 
					# wakeup = "leftcontrol"; 
				}; 
			};
		};
	}; 

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
