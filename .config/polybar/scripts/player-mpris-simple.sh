#!/bin/sh

player_status=$(playerctl status 2>/dev/null)
artist=$(playerctl metadata artist 2>/dev/null)
title=$(playerctl metadata title 2>/dev/null)
pos=$(playerctl position 2>/dev/null)
length=$(playerctl metadata mpris:length 2>/dev/null)

MAX_TRACK_LENGTH=60

if [ -n "$length" ]; then
    length_sec=$((length / 1000000))
    len_fmt=$(printf '%02d:%02d' $((length_sec/60)) $((length_sec%60)))
else
    len_fmt="--:--"
fi

if [ -n "$pos" ]; then
    pos_fmt=$(printf '%02d:%02d' $(echo "$pos" | awk '{print int($1/60), int($1%60)}'))
else
    pos_fmt="--:--"
fi

time_fmt="[$pos_fmt/$len_fmt]"

if [ -n "$artist" ] && [ -n "$title" ]; then
    track_info="$artist - $title"
    
    if [ ${#track_info} -gt $MAX_TRACK_LENGTH ]; then
        track_info=$(echo "$track_info" | cut -c 1-$MAX_TRACK_LENGTH)…
    fi
    
    echo "$track_info $time_fmt"
else
    sleep 0.2
    artist=$(playerctl metadata artist 2>/dev/null)
    title=$(playerctl metadata title 2>/dev/null)
    if [ -n "$artist" ] && [ -n "$title" ]; then
        track_info="$artist - $title"
        
        if [ ${#track_info} -gt $MAX_TRACK_LENGTH ]; then
            track_info=$(echo "$track_info" | cut -c 1-$MAX_TRACK_LENGTH)…
        fi
        
        echo "$track_info $time_fmt"
    else
        echo "-"
    fi
fi 
