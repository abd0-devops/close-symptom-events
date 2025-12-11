#!/bin/bash

#********Functions************
check_incident_exists(){
	local incident=$1
	grep -q "^${incident}" ticket_status
}
#------------------------------------------------------------------

get_incident_status(){
	local incident=$1
	awk -v inc="${incident}" '$1 == inc {print $2}' ticket_status
}
#--------------------------------------------------------------------
get_event_id(){
	local incident=$1
	awk -v inc="${incident}" '$1 == inc {print $2}' events_tickets
}
#******End Functions***********


echo "Enter the incident Number"
read INCIDENT_NUMBER

if ! check_incident_exists "$INCIDENT_NUMBER" 
then
	echo "Error: Incident $INCIDENT_NUMBER does not exist"
	exit 1
fi


STATUS=$(get_incident_status "$INCIDENT_NUMBER")
EVENT_ID=$(get_event_id "$INCIDENT_NUMBER")

if [ "$STATUS" = "Closed" ]
then
    
	echo "$EVENT_ID Closed" >> events_status.txt

    echo "Incident $INCIDENT_NUMBER is closed."
    echo "Event $EVENT_ID has been marked as closed."
else
    echo "Incident $INCIDENT_NUMBER is still open."
    echo "No action taken for event $EVENT_ID."
fi

echo "Current status written to events_status.txt"

