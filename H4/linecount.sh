#!/bin/bash

IFS=$'\n'
teller=0

for line in $(cat "$1")
do
	((teller++))
done

echo "$teller lines in $1"
