#!/bin/sh

STEP=4
MAX_VOL=100
SOURCE="@DEFAULT_SOURCE@"

case $1 in
    --toggle)
        pactl set-source-mute "$SOURCE" toggle
        ;;
    --up)
        CURRENT_VOL=$(pactl get-source-volume "$SOURCE" | grep -oP '\d+(?=%)' | head -n 1)
        if [ "$CURRENT_VOL" -lt "$MAX_VOL" ]; then
            pactl set-source-volume "$SOURCE" +"$STEP"%
        fi
        ;;
    --down)
        pactl set-source-volume "$SOURCE" -"$STEP"%
        ;;
    *)
        if pactl get-source-mute "$SOURCE" | grep -qi "yes"; then
            echo " "
        else
            VOL=$(pactl get-source-volume "$SOURCE" | grep -oP '\d+(?=%)' | head -n 1)
            echo " ${VOL}%"
        fi
        ;;
esac
