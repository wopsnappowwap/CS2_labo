#!/bin/bash

IFS=$'\n'
teller=0

for lijn in $(cat /etc/passwd)
do
	if [ -n "$lijn" ]; then
	let teller+=1
	echo "$lijn"
	fi
done
echo "er zijn $teller lijnen"
