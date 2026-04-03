#!/bin/bash

case "$1" in
    shutdown)
        systemctl poweroff
        ;;
    reboot)
        systemctl reboot
        ;;
    exit)
        hyprctl dispatch exit
        ;;
esac