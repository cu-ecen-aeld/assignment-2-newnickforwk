#!/usr/bin/bash

if [ $# -ne 2 ]; then
	echo "Missing parameters: pass path of search and text to be searched"
	exit 1
fi

find_dir=$1
search_str=$2

#check dir
if ! [[ -d ${find_dir} ]]; then
	echo "Find path is not a directory"
	exit 1
fi

#find files
count_files=$(find ${find_dir} -type f | wc -l - | cut -s -f 1 -d ' ')
#find str
count_str_entries=$(find ${find_dir} -type f -print0 | xargs -0 grep ${search_str} | wc -l - | cut -s -f 1 -d ' ')

echo "The number of files are ${count_files} and the number of matching lines are ${count_str_entries}"
