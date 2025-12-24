#!/bin/bash

function get_time
{
TIME="Time: $(timedatectl status | grep -o "Local.*" | cut -d " " -f 5)"
printf "%s\n" "$TIME"
}
