#!/bin/bash
###########################################
#basic SRE script
#1  monitor https://unreliablebanking.cloudroom.io
#2  check for availability on the URL /getbalance
##########################################
while true; do
 sleep 3
 echo "Probing https://unreliablebanking.cloudroom.io/getbalance"
done
