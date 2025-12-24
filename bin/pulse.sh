#!/bin/bash

function make_pulse {
	
	FIRST="√\/—•——√\/—•——√\\"
	SECOND="——√\/—•——√\/—•—√"
	THIRD="-•——√\/—•——√\/—•"
	FOURTH="\/—•——√\/—•——√\/"
	NUM=$((`date +"%-S"`%4))
	
	echo -n "[" 
	case $NUM in
		0) printf "%s]\n" $FIRST ;;
		1) printf "%s]\n" $SECOND ;;
		2) printf "%s]\n" $THIRD ;;
		3) printf "%s]\n" $FOURTH ;;
	esac
}
#make_pulse
