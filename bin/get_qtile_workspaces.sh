#!/bin/bash

function get_qtile_workspaces
{
	CURRENT=$(qtile cmd-obj -o root -f get_groups | jq -r ".[] | select(.screen != null) | .name")
	ALL=$(qtile cmd-obj -o root -f get_groups | jq -r ".[].name")
	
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
