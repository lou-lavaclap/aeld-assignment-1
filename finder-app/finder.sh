#!/bin/sh
# Test Script for assignment 1

if [ $# -lt 2 ]
then
    echo "Usage: $0 <directory> <string>"
    exit 1
fi
if [ ! -d "$1" ]
then
    echo "Error: $1 is not a directory"
    exit 1
fi

filescount=$(find "$1" -type f | wc -l)
matchcount=$(grep -r "$2" "$1" 2>/dev/null | wc -l)

echo "The number of files are ${filescount} and the number of matching lines are ${matchcount}"