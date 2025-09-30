#!/bin/bash

let=60


while [ "$let" -ge  0 ];
do
	echo -ne "\b\b\b$let "
	((let--))
	sleep .1
done

echo " "
