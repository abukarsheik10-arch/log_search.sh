#!/bin/bash
if [ "$#" -ne 1 ]; then
    echo "Usage: ./test.sh filename"
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "File does not exist!" 
    exit 1
fi


count=$( grep -iE "error|failed" "$1" | tee errors.txt | wc -l)
echo "There are $count errors"




