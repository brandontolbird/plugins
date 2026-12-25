#!/bin/sh

board_id=$(smbmsg -f /dev/smb1 -s 0x62 -c 0x00 -i 1 | cut -c 4-5)

if [ ! -z $board_id ] && [ ! -z $1 ] && [ ! -z $2 ] && [ ! -z $3 ]; then
    red=$(( $1 & 0xff ))
    green=$(( $2 & 0xff ))
    blue=$(( $3 & 0xff ))
    dim_red=$(( $red / 2 ))
    dim_green=$(( $green / 2 ))
    dim_blue=$(( $blue / 2 ))
    # set front LED to green
    # format is -c (red) -o 2 (green) (blue) (some models lack a blue led)
    $( while true; do smbmsg -f /dev/smb1 -s 0x40 -c $red -o 2 $green $blue; sleep 1; smbmsg -f /dev/smb1 -s 0x40 -c $dim_red -o 2 $dim_green $dim_blue; sleep 1 ; done ) &
    echo $! > /tmp/blink_led.pid
fi



