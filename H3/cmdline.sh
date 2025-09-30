#!/bin/bash

# bevaat een soort null byte dus moet met --text maar zoiets komt niet op examen

for file in /proc/*/cmdline
do
	if [ -f "$file" ]; then
		grep -H --text "sbin" "$file"
	fi
done
