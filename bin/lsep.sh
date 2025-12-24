#!/bin/bash

#lsep stands for lock, sleep, exit, and power 

function lsep
{
	#LOCK="%{A:loginctl lock-session:}L%{A}"
	#LOCK="%{A:hyprlock:}L%{A}"
	LOCK="%{A:slock:}L%{A}"
	SLEEP="%{A:slock & sleep 1 & systemctl suspend:}S%{A}"
	#EXIT="%{A:qtile:}E%{A}"
	EXIT="E"
	POWER="P"

	printf "%s\n" "$LOCK $SLEEP $EXIT $POWER"
}
