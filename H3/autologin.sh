#!/bin/bash

# check arguments
if [ $# -lt 3 ]; then
	echo "Usage: $0 hostname username password"
	exit 1
fi

# check sudo
if [ "$(id -u)" != "0" ]; then
	echo "Run het bestand als root"
	exit 1
fi

# check ssh
if [ -z "$(which ssh 2>/dev/null)" ]; then
	echo "SSH is niet geïnstalleerd"
	exit 1
fi

# check ssh service response
if ! nc -w 1 127.0.0.1 22 2>/dev/null >/dev/null; then
	echo "De lokale ssh service reageert niet"
	exit 1
fi

# adduser
username="testuser"
paswoord="mypassword"

adduser "$username"

cat > expect.sh <<EOF
#!/usr/bin/expect -f
set timeout 20
spawn ssh -o "StrictHostKeyChecking no" "$username"@127.0.0.1
expect "*assword:*"
send "mypassword\r"
interact
EOF

chmod +x expect.sh
dat ./autologin.sh
