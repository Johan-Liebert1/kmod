#!/bin/bash

sigterm_caught() {
    echo "sigterm_caught"
}

sigint_caught() {
    echo "sigint_caught"
}

trap sigterm_caught SIGTERM
trap sigint_caught SIGINT

while true; do 
    sleep 1
done
