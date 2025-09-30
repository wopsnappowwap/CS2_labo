#!/bin/bash

error_geen_ab="Het programma ab is niet geïnstalleerd"
error_url="De url is niet beschikbaar"


# a)
which ab >/dev/null || (echo $error_geen_aub >&2 && exit 1)


# b)
if [ -z $1 ]; then
	urluser="127.0.0.1/"
else
	urluser="$1"
fi

# c)
curl -o /dev/null --silent --head --connect-timeout 1 "$urluser"
if [ $? -ne 0 ]; then
	echo "$error_url" && exit 1
fi
ab -n 100 -c 10 "$urluser"
