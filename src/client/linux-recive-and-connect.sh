#!/bin/bash


PORT=1576


echo "Promised IP from Jimbrootan yet to recive at $PORT..."


RECEIVED=$(nc -l -p $PORT)


IP=$(echo "$RECEIVED" | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | head -n1)


if [ -z "$IP" ]; then

    echo "PC no head found, use mouse and keybord..."

    exit 1

fi


echo "Received IP: $IP"


flatpak run --command=input-leapc io.github.input_leap.input-leap \

    --disable-crypto \

    --name jam \

    "$IP"

exit 1

