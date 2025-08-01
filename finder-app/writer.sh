#!/usr/bin/bash

if [ $# -ne 2 ]; then
	echo "Missing parameters: pass path and text"
	exit 1
fi

file_path=$1
write_str=$2

#check if not dir
if [[ -d ${file_path} ]]; then
	echo "Path does not contain file name"
	exit 1
fi

#create path
mkdir -p $(dirname ${file_path})
if [ $? -ne 0 ]; then
	echo "Unable to create path"
	exit 1
fi

#create file
touch ${file_path} 2> /dev/null
if [ $? -ne 0 ]; then
	echo "Unable to create file"
	exit 1
fi

echo ${write_str} > ${file_path}



