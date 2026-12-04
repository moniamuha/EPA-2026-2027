#!/bin/bash
###########################################
#basic SRE script
#1 monitor https://unreliablebanking.cloudroom.io
#2 check for availability on the URL /getbalance using curl
#3 use curl w retry and connect-timeout options

###########################################
url="https://unreliablebanking.cloudroom.io/getbalance"
while true; do
 sleep 3
 echo "testing curlconnectretry" $curlconnectretry
 curlconnectretry="$(curl --retry 3 --connect-timeout 3 $url)"
done

