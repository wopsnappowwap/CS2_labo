#!/bin/bash

starttime=$(date +%s%N)

#zenity --warning --title "Hallo" --text "$date"
sleep 2

endtime=$(date +%s%N)

difference=$((endtime - starttime))

nanoseconds="$difference"
milliseconden=$((difference / 1000000))
seconden=$((difference / 1000000000))

echo -e "script duurde:\n$nanoseconds nanoseconden"
echo "$milliseconden milliseconden"
echo "$seconden seconden"
