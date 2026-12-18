#!/bin/sh

if [ $# -lt 2 ]
then
    echo "Usage: $0 <directory> <string>"
    exit 1
fi

mkdir -p "$(dirname "$1")"

echo "$2" > "$1"
if [ $? -ne 0 ]
then
    echo "Error: Could not write to $1"
    exit 1
fi
