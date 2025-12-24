#!/bin/bash

function get_hyprland_workspaces
{
	CURRENT=$(hyprctl activeworkspace | head -n 1 | cut -d " " -f 3)
	ALL=$(hyprctl workspaces | rg "workspace ID" | cut -d " " -f 3 | sort)
	
	FINAL=""
	for wksp in $ALL ; do
		if [[ $CURRENT -eq $wksp  ]] ; then
			FINAL="$FINAL %{+o}$wksp%{-o}"	
		else
			FINAL="$FINAL $wksp"
		fi
	done

	printf "%s\n" "Workspaces: $FINAL"
	FINAL=""
}
