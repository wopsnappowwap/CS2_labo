#!/bin/bash

function check_ssh_service() {
	if nc -w 1 127.0.0.1 22 2>/dev/null >/dev/null; then
	        return 0
	else
		return 1
	fi
}

function check_ssh() {
	if [ -n "$(which ssh 2>/dev/null)" ]; then
		return 0
	else
		return 1
	fi
}

function usage() {
	echo "Usage: $0 [options] <bestand>"
	echo
	echo "Opties:"
	echo "  -h, --help      Toon dit helpbericht"
	echo "  -t <tijd>       Stel de wachttijd in seconden in"
	echo
	echo "Voorbeeld:"
	echo "  $0 -t 5 script.sh"
}

error_exit() {
    echo "❌ Fout: $1" >&2
    exit 1
}

if [ $# -eq 0 ] || [ $1 = "-h" ] || [ $1 = "--help" ]; then
	usage
	error_exit
	exit 0
fi
