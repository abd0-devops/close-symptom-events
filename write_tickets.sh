#!/bin/bash

#this is a script for create 100 tickets 

echo "#This is a script for displaying tickets." > ticket_status

#create 100 ticket

for i in {1..100}
do
	INCIDENT="INC00040$(printf "%03d" $i)"

	if [ $((RANDOM %2)) -eq 0 ]
	then
		STATUS="Opened"
	else
		STATUS="Closed"
	fi
	echo "$INCIDENT $STATUS " >> ticket_status
done

