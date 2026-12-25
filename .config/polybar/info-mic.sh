#!/bin/sh

muted_status=$(pactl get-source-mute @DEFAULT_SOURCE@ | awk '{print $2}')

if [ "$mute_status"="no" ]; then
	CHAR=" "
	VAL="on "
else
	CHAR=""
	VAL="off"
fi

echo "$CHAR $VAL"
