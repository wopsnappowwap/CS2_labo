#!/bin/bash

error_geen_ab="Het programma ab is niet geïnstalleerd"
error_url="De url is niet beschikbaar"

# sudo check
if [ "$(id -u)" != "0" ]; then
	echo "start script als root"
	exit 1
fi

# a)
if [ -z "$(which ab 2>/dev/null)" ]; then
	echo "$error_geen_ab"
	shopt -s nocasematch
	echo "Wil je apache-2 utils installeren (y/n)"
	read install_apache
	if [ "$install_apache" = "y" ]; then
		apt update
		if ! apt install -y apache2-utils; then
		echo "installatie mislukt" >&2
		exit 3
		fi
	fi
	echo "Apache 2 is succesvol geïnstalleerd"
fi

# b)
if [ -z "$1" ]; then
	urluser="127.0.0.1/"
else
	urluser="$1"
fi

# c)
curl -o /dev/null --silent --head --connect-timeout 1 "$urluser"
if [ "$?" -ne 0 ]; then
	echo "$error_url" && exit 1
fi
ab -n 100 -c 10 "$urluser"
