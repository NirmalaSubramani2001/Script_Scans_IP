#!/bin/bash

is_alive_ping() {
    ping -c 1 -W 1 "$1" > /dev/null
    [ $? -eq 0 ] && echo "Node with IP: $1 is UP"
}

for i in 192.168.56.{1..255}
do
    is_alive_ping "$i" &
done

exit