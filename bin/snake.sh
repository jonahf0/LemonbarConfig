#!/bin/bash

function make_snake {
	
	FIRST='°º¤ø,¸¸,ø¤º°`°º¤ø,¸,ø¤°º¤ø,¸¸,ø¤º°`°º¤ø,¸'
	SECOND=',ø¤º°`°º¤ø,¸,ø¤°º¤ø,¸¸,ø¤º°`°º¤ø,¸¸,ø¤º°'
	NUM=$((`date +%S`%2))
	
	if [[ $NUM -eq 0 ]] ; then
		echo $FIRST
	else 
		echo $SECOND
	fi
}
