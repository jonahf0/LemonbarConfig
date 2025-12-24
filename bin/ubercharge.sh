#!/bin/bash

function build_ubercharge {
	ACTIVATE=$((`date +"%-S"`/50%2))	
	#echo $ACTIVATE	
	
	if [[ $ACTIVATE -eq 0 ]] ; then 
		NUMOFCHAR=$((`date +"%-S"`/6))
		FILL=`printf '%*s' $NUMOFCHAR '' | tr ' ' "*"`
		PAD=`printf '%*s' $((10-$NUMOFCHAR)) ''`
		echo "UBER:[$FILL$PAD]"
	else
		NUMOFCHAR=$((`date +"%-S"`/6))
		FILL=`printf '%*s' $NUMOFCHAR '' | tr ' ' "*"`
		PAD=`printf '%*s' $((10-$NUMOFCHAR)) ''`
		echo "UBER:[$FILL$PAD]"

	fi 
}
build_ubercharge
