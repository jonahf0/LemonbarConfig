#!/bin/bash

function launch_gui
{
	alacritty -e "iwctl"
}

function check_internet
{

#dev="$(echo -n $line | cut -d ":" -f 2)"
dev="wlan0"
ssid="$(iwctl station wlan0 show | grep "Connected network." | tr -s " " | cut -d " " -f 4)"

string="Net: $ssid ($dev)"

#if test $(echo -n $string | wc -c) -gt 12 ; then
#	echo -n "${string:0:15}..."
#else
#	echo -n $string
#fi

printf "%s\n" "%{A:launch_gui:}$string%{A}"
}
