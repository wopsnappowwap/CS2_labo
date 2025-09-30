#!/bin/bash

prog="/bin/df"
if [ -x "${prog}" ]
then
	echo "$prog bestaat"
	${prog} -h
	exit 0
else
	echo "$prog bestaat niet" >&2
	exit 1
fi
