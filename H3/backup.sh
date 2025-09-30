#!/bin/bash

errorlog="/var/log/error_$(basename $0).log"
backuplog="/var/log/backup_$(basename $0).log"

# Run als root
if [ "$(id -u)" != "0" ]; then
	echo "dit moet je als root uitvoeren" >&2
	exit 1
fi

# Check argument
if [ -z "$1" ]; then
	echo "Opstarten met een directory als eerste argument: bv .$0 /home"
	exit 0
fi
 
if ! [ -d "$1" ]; then
    echo "$1 bestaat niet of is geen directory."
    exit 1
fi

path="$1"

mkdir -p ~/backup

shopt -s globstar

for file in "$path"/**/*.sh; do
    [ -f "$file" ] && cp "$file" ~/backup
done


tar -czf ~/Backup_2013_02_10_10_44.tar.gz -C ~/backup
