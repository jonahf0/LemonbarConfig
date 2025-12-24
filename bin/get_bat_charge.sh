#!/bin/bash

function get_bat_charge
{
BAT=$(upower -i /org/freedesktop/UPower/devices/battery_BAT0 | rg 'percentage' | tr -d " " | cut -d ":" -f 2)

if [[ $(($(echo $BAT | tr -d '%') < 25)) -eq 1 ]]; then
	BAT="%{F$RED}$BAT"
fi

printf "%s\n" "Battery: $BAT"
}
