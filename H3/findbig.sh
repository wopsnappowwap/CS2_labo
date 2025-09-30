#!/bin/bash


if [ "$1" = "--help" ]; then
	echo "Geef als eerste argument een path (default /)."
	echo "Geef als tweede argument de grootte van het bestand (default 10MB)."
	exit 0
elif [ "$1" = "--version" ]; then
	echo "$0 versie 0.1"
	exit 0
else
	if [ -z "$1" ]; then
		path="/"
	else
		path="$1"
	fi
	if [ -z "$2" ]; then
		size=10
	else
		size="$2"
	fi

	find "$path" -type f -size "+${size}M" -exec stat -c '%s %n' {} \;
fi




