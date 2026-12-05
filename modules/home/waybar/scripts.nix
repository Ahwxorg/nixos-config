{
  pkgs,
  username,
  lib,
  ...
}:
# let
#   waybar-module-pomodoro = pkgs.callPackage ./waybar-module-pomodoro.nix { };
# in
{
  home.file = {
    "/home/${username}/.local/bin/waybar-yubikey" = {
      executable = true;
      text = ''
        socket="''${XDG_RUNTIME_DIR:-/run/user/$UID}/yubikey-touch-detector.socket"

        while true; do
            touch_reasons=()

            if [ ! -e "$socket" ]; then
                printf '{"text": "Waiting for YubiKey socket"}\n'
                while [ ! -e "$socket" ]; do sleep 1; done
            fi
            printf '{"text": ""}\n'

            nc -U "$socket" | while read -n5 cmd; do
                reason="''${cmd:0:3}"

                if [ "''${cmd:4:1}" = "1" ]; then
                    touch_reasons+=("$reason")
                else
                    for i in "''${!touch_reasons[@]}"; do
                        if [ "''${touch_reasons[i]}" = "$reason" ]; then
                            unset 'touch_reasons[i]'
                            break
                        fi
                    done
                fi

                if [ "''${#touch_reasons[@]}" -eq 0 ]; then
                    printf '{"text": ""}\n'
                else
                    if [ "$1" == "0" ]; then
                      printf '{"text": ""}\n'
                    else
                      printf '{"text":"%s"}\n' "''${touch_reasons[@]}"
                    fi
                fi
            done

            sleep 1
        done
      '';
    };
    "/home/${username}/.local/bin/waybar-screenrecord" = {
      executable = true;
      text = ''
        #!/bin/sh

        output_off="{\"text\": \"<span color='#aaaaaa'></span>\", \"tooltip\": \"Not recording\", \"alt\": \"\", \"class\": \"\" }"
        output_rec="{\"text\": \"<span color='#e98989'></span>\", \"tooltip\": \"Recording\", \"alt\": \"\", \"class\": \"\" }"

        pidof wf-recorder > /dev/null 2>&1
        if [ $? -eq 0 ]
        then
          if [[ "$1" == "toggle" ]]
          then
            killall -s SIGINT wf-recorder > /dev/null 2>&1
            notify-send -a screenrecorder -t 3000 'Screen recording' "Screen recording was stopped!"
            echo -n $output_off
            exit 0
          fi
          echo -n $output_rec
          exit 0
        else
          if [[ "$1" == "toggle" ]]
          then
            geometry=$(slurp)
            if [ $? -eq 0 ]
            then
              notify-send -a screenrecorder -t 3000 'Screen recording' "Screen recording was started!"
              sleep 3
              wf-recorder -f "$HOME/downloads/$(date +'screenrecording_%Y-%m-%d-%H%M%S.mp4')" -g "$geometry" > /dev/null 2>&1 &
              echo -n $output_rec
              exit 0
            fi
          fi
          echo -n $output_off
          exit 0
        fi
      '';
    };
    "/home/${username}/.local/bin/waybar-bluetooth" = {
      executable = true;
      text = ''
                #!/usr/bin/env zsh

                typeset -A known=(
                  'airpods pro' '2C:18:09:EF:BD:11'
                  'wh-1000xm3'  '38:18:4C:D4:B7:B4'
        	  'aerox 5 wl'  '1C:FB:B4:4B:9A:28'
                  'ergo m575s'  'DB:09:5E:44:20:18'
        	  'hhkb'        'D5:7A:B9:0F:0C:15'
                  'ch700n'      '38:18:4C:D1:AE:48'
                  'trackpad'    '38:18:4C:D4:B7:B4'
                  'cold fuse'   '39:16:59:C9:60:4F'
                )

                function get_addr_or_fail () {
                  if [ "$known[$1]" = "" ]
                  then
                    printf 'No device specified\n'
                    exit 1 
                  fi
                  printf "$known[$1]"
                }

                case "$1" in
                  "list")
                    for k v ("''${(@kv)known}") printf "$k\n"
                    ;;
                  "toggle")
                    device=""
                    tmp="$2"
                    if [ "$tmp" = "" ] 
                    then
                      tmp=$($0 list | bemenu --ignorecase)
                    fi
                    device=$(get_addr_or_fail "$tmp")
                    is_connected=$(bluetoothctl info $device | grep -i 'connected: yes')
                    if [ "$is_connected" != "" ]
                    then
                      bluetoothctl disconnect $device
                    else
                      bluetoothctl connect $device
                    fi
                    ;;
                  "status")
                    device=$(get_addr_or_fail "$2")
                    is_connected=$(bluetoothctl info $device | grep -i 'connected: yes')
                    if [ "$is_connected" != "" ]
                    then
                      echo "{\"text\": \"Connected\", \"class\": \"custom-btdevice\", \"alt\": \"connected\" }"
                    else 
                      echo "{\"text\": \"Disconnected\", \"class\": \"custom-btdevice\", \"alt\": \"disconnected\" }"
                    fi
                    ;;
                  *)
                    printf "$0 list|toggle <device>|status <device>\n"
                    exit 1
                    ;;
                esac
      '';
      # "/home/${username}/.local/bin/waybar-cpu" = {
      #   executable = true;
      #   text = ''
      #   '';
      # };
    };
    "/home/${username}/.local/bin/waybar-minutes" = {
      executable = true;
      text = ''
        #!/bin/sh

        echo $(( (24 - $(date +%H)) * 60 - $(date +%M) ))
      '';
    };
    "/home/${username}/.local/bin/waybar-music" = {
      executable = true;
      text = ''
        #!/usr/bin/env sh

        META="{{ trunc(artist,17) }} - {{ trunc(title,17) }}"
        PLAYERS="spotify ncspot mpv mpd spotify_player"

        for PLAYER in $PLAYERS; do
        	# if the player is not playing, continue to the next player, until we find one that is playing
        	[ "$(playerctl --player=$PLAYER status 2>/dev/null)" != "Playing" ] && continue
        	text=$(playerctl metadata --player $PLAYER --format "$META")
        	echo -e "{\"text\":\""$text"\", \"class\":\"Playing\"}"
        	exit 0
        done

        ICON="❚❚ "
        PAUSERS="spotify ncspot mpd"
        for PAUSER in $PAUSERS; do
        	[ "$(playerctl --player=$PAUSER status 2>/dev/null)" == "Paused" ] || [ "$(playerctl --player=$PAUSER status 2>/dev/null)" == "Stopped" ] && text="$ICON"$(playerctl metadata --player $PAUSER --format "$META") && echo -e "{\"text\":\""$text"\", \"class\":\""paused"\"}" && exit 0
        done
      '';
    };
    "/home/${username}/.local/bin/waybar-devices" = {
      executable = true;
      text = ''
        #!/usr/bin/env bash

        if [[ "$(hostname)" == "sakura" ]]; then
          MICROPHONE_STATE="$(sudo framework_tool --privacy | tail -n2 | head -n1)"
          CAMERA_STATE="$(sudo framework_tool --privacy | tail -n1)"

          if [[ "$(echo $MICROPHONE_STATE | grep 'Microphone: Connected')" ]]; then
          	MIC=1
          	MTEXT="microphone: available!"
          else
          	MIC=0
          	MTEXT=""
          fi

          if [[ "$(echo $CAMERA_STATE | grep 'Camera: Connected')" ]]; then
          	CAM=1
          	CTEXT="camera: available!"
          else
          	CAM=0
          	CTEXT=""
          fi

          echo "$CTEXT $MTEXT"
        fi
      '';
    };
    "/home/${username}/.local/bin/waybar-powerdraw" = {
      executable = true;
      text = ''
        #!/usr/bin/env zsh

        cat /sys/class/power_supply/*/current_now /sys/class/power_supply/*/voltage_now | xargs | awk '{print $1*$2/1e12 " W"}'
      '';
    };
    "/home/${username}/.local/bin/waybar-vpn" = {
      executable = true;
      text = ''
        #!/usr/bin/env bash

        STATUS="$(ivpn status | grep VPN | head -n1 | awk '{print $3}' | tr '[:upper:]' '[:lower:]')"
        NODE="$(ivpn status | head -n2 | tail -n1 | awk '{print $1}')"
        LOCATION="$(ivpn status | head -n2 | tail -n1 | awk '{print $3, $4, $5, $6, $7, $8}' | tr '[:upper:]' '[:lower:]')"
        IPV4="$(ivpn status | grep 'Server IP' | awk '{print $4}')"

        echo "$STATUS" | grep -Eioq 'connected|connecting' && TEXT="{\"text\":\"$STATUS ($LOCATION)\",\"location\":\"$LOCATION\",\"node\":\"$NODE\"}" # || ip address show tailscale0 | grep "global tailscale0" && TEXT="{\"text\":\"tailscale ($LOCATION)\",\"location\":\"$LOCATION\",\"node\":\"$NODE\"}"
        echo "$STATUS" | grep -Eioq 'disconnected' && TEXT="{\"text\":\"$STATUS\",\"location\":\"$LOCATION\",\"node\":\"$NODE\"}"

        echo "$TEXT"
      '';
    };
    "/home/${username}/.local/bin/waybar-weather" = {
      executable = true;
      text = ''
        #!/usr/bin/env sh

        curl 'wttr.is?format=%c+(%p)+%t+(%f)+%w+(%S,+%s)\n'
      '';
    };
    "/home/${username}/.local/bin/waybar-memory" = {
      executable = true;
      text = ''
        echo "$(free -t -m | tail -n1 | awk '{printf "%.1f/%.1f", $3/1024, $2/1024}')"
      '';
    };
  };
  home.packages = with pkgs; [
    wf-recorder
    bemenu
    ncspot
    # waybar-module-pomodoro
  ];
}
