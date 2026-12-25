#!/usr/bin/env bash

# Terminate already running bar instances
pkill polybar

# Wait until the processes have been shut down
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done


for m in $(polybar -m | cut -d: -f1); do
	MONITOR=$m polybar b0 &
	MONITOR=$m polybar b1 &
done

echo "Bars launched..."
