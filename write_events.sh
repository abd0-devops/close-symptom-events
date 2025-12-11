#!/bin/bash

#this is a script to to write the events

echo "#this is a file to display events tickets" > events_tickets

for i in {1..100}
do
	INCIDENT="INC00040$(printf "%03d" $i)"
	EVENT_ID="6192fd9a-9b03-71ec-01b9-0a4e234$(printf "%03d" $i)"
	echo "$INCIDENT $EVENT_ID" >> events_tickets
done


