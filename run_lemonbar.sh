#!/bin/bash

#import every function from bin
BIN="/home/jonah/Code/LemonbarConfig/bin/"
for file in $(find $BIN -maxdepth 1 -type f) ; do
	source ${file}
done

FIFO=/home/jonah/Code/LemonbarConfig/LemonFifo


#ADD SLEEP TIMES TO PREVENT CONSTANT UPDASTEA
while true ; do get_bat_charge ; sleep 30 ; done > "$FIFO" &
while true ; do check_internet ; sleep 10 ; done > "$FIFO" &
while true ; do get_time ; sleep 1 ; done > "$FIFO" &
while true ; do get_qtile_workspaces ; sleep 1 ; done > "$FIFO" &
while true ; do get_volume ; sleep 1 ; done > "$FIFO" &
while true ; do make_pulse ; sleep 1 ; done > "$FIFO" &

while read -r line ; do 
	case $line in 
		*Net*)			
			NET=$line
			;;
		Time*)
			TIME=$line
			;;
		Battery*)
			BAT=$line
			;;
		*Workspaces*)
			WKSP=$line
			;;
		*Volume*)
			VOLU=$line
			;;
		\[*)
			PULSE=$line
	esac
	
	printf "%s\n" "%{l}%{F$RED}%{U$RED} [%{+u} $WKSP %{-u}]%{F-} %{F$LAV}%{U$LAV}%{+u}$PULSE%{-u}%{F-} %{r}| %{F$GREEN}%{U$GREEN}%{+u}$BAT%{-u}%{F-} %{F$YELLOW}%{U$YELLOW}%{+u}$NET%{-u}%{F-} %{F$MAGENTA}%{U$MAGENTA}%{+u}$TIME%{-u}%{F-} %{F$ORANGE}%{+u}$VOLU%{-u}%{F-} %{F$CYAN}%{U$CYAN}%{+u}$(lsep)%{-u}%{F-} | "
done < "$FIFO" | ~/Code/LemonbarConfig/lemonbar-xft/lemonbar -f "Fira Mono" -B "#282c34#" -F "#bbc2cf" -g 1900x30+10+10 | bash
