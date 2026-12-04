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
# echo "Testing url:" $url
# echo "Testing test1:" $test1
# echo "Testing retry:" $retry
# echo "testing connect:" $connect
# echo "testing curlconnectretry" $curlconnectretry
 echo "curl --retry 3 --connect-timeout 3 $url"
 test1="$(curl $url)"
 retry="$(curl --retry 3 $url)"
 connect="$(curl --connect-timeout 3 $url)"
 curlconnectretry="$(curl --retry 3 --connect-timeout 3 $url)"
done

