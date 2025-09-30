#!/bin/bash

# Dit start met netcat een luisterende poort
# (optie kleine L)op poort 13

if [ "$(id -u)" != "0" ]; then
	echo "Je moet dit script runnen als root"
	exit 0
fi

if [ -z "$(which netcat 2>/dev/null)" ]; then
	echo "Netcat is niet geïnstalleerd op het systeem"
fi

nc -l 13 &

for port in {1..100}
do
	lsof -nPi tcp:"$port" | grep -i "listen"
done
