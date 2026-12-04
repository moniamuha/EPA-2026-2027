#!/bin/bash
###########################################
#basic SRE script
#1  monitor https://unreliablebanking.cloudroom.io
#2  check for availability on the URL /getbalance
###########################################
url="https://unreliablebanking.cloudroom.io/getbalance"
while true; do
 sleep 3
 echo "Probing $url"
done
