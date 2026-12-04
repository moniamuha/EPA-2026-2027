#!/bin/bash
###########################################
#basic SRE script
#1  monitor https://unreliablebanking.cloudroom.io
#2  check for availability on the URL /getbalance using curl
###########################################
url="https://unreliablebanking.cloudroom.io/getbalance"
test1="$(curl $url)"
while true; do
 sleep 3
 echo "Testing url:" $url
 echo "Testing curl:" $test1
done
