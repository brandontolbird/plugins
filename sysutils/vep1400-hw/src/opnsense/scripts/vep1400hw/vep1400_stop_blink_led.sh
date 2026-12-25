#!/bin/sh

script_pid=$(pgrep -P `cat /tmp/blink_led.pid`)

if [ ! -z $script_pid ]; then
    kill $script_pid
fi

