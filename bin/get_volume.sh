#!/bin/bash

function get_volume {
	BASE="Volume:"
	STRING="$BASE $(amixer -D pulse sget Master | rg 'Front Left: Playback' | rg -o --color never '[0-9][0-9]%')"
	printf "%s\n" "$STRING"
}
