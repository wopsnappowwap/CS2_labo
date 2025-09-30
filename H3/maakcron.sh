#!/bin/bash

error_root="Dit script moet opgestart worden als root"
error_parameter="Het moet een eerste argument krijgen"
error_file="Dit bestand bestaat niet"
error_executable="Het eerste bestand moet een uitvoerbaar bestand zijn"


# a)
if [ "$(id -u)" != "0" ]; then
	echo "$error_root"
	exit 0
fi

echo "# Minute Hour Day_of_Month Month Day of Week User Command" > /etc/cron.d/backupcron
echo "# (0-59) (0-23) (1-31) (1-12) (0-6)" >> /etc/cron.d/backupcron



# d)
if [ "$1" = "--remove" ]; then
	if [ -e "etc/cron.d/backup.sh.cron" ]; then
		rm etc/cron.d/backup.sh.cron
	else
		echo "etc/cron.d/backup.sh.cron bestaat niet"
	fi
exit 0
fi

# e)
if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
	echo "-- remove	   Remove cron file"
	echo "--help       Display this help message"
	exit 0
fi


# b)
if [ -z "$1" ]; then
	echo "$error_parameter"
	exit 0
fi

# extra tussenstap
if ! [ -e "$1" ]; then
	echo "$error_file"
	exit 0
fi

# c)
if ! [ -x "$1" ] || ! [ -r "$1" ]; then
	echo "$error_executable"
fi
