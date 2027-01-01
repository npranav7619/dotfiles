#!/usr/bin/env bash
# Power menu: lock / logout / sleep / restart / shutdown, picked via wofi.
set -euo pipefail

icon_lock=$''
icon_logout=$''
icon_sleep=$''
icon_restart=$''
icon_shutdown=$''

options="${icon_lock}  Lock\n${icon_logout}  Logout\n${icon_sleep}  Sleep\n${icon_restart}  Restart\n${icon_shutdown}  Shutdown"

chosen=$(echo -e "$options" | wofi --dmenu --prompt "Power" --width 300 --height 265 --cache-file /dev/null)

case "$chosen" in
    *Lock) exec swaylock -f ;;
    *Logout) exec swaymsg exit ;;
    # swayidle's before-sleep hook (sway config) locks the screen first.
    *Sleep) exec systemctl suspend ;;
    *Restart) exec systemctl reboot ;;
    *Shutdown) exec systemctl poweroff ;;
esac
