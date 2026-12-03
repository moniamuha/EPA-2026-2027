#!/bin/bash

#script that adds 2 commands of choice & explains what they do + how they improved logic of program

#the 2 commands are:
#
#AND
#

noargFun() {
	if [ $# != 1 ]; then
        	echo "Usage: $0 [MAX_NR_OF_CORES]"
        	exit 1
	elif [[ $1 =~ [^0-9] || $1 =~ ^[-][0-9] ]]; then
        	echo "The arg needs to be a positive number"
        	exit 1
	elif [[ $1 =~ ^[0-9]*$ ]]; then
        	echo "User provided $1 as the max nr of cores"
	fi
}

nrofprocFun() {
	num_cpu=$(grep -c processor /proc/cpuinfo)
	echo "The result of command: 'grep -c processor /proc/cpuinfo' is $num_cpu"
	
	#extra command 1:
	 =$(man -k grep)
	echo "$"

	num_proc=$(nproc --all)
	echo "The result of command: 'nproc --all' is $num_proc"

	if [[ $1 > $num_cpu || $1 > $num_proc ]]; then 
        	echo "ERROR"
        	exit 1
	else
        	echo "OK"
        	exit 1
	fi
}

#function call
noargFun $1
nrofprocFun $1
