#!/bin/bash

if [ $# -ne 2 ]; then 
echo "Error: two arguments required."
echo "Usage: $0 <writefile> <writestr>"
fi

writefile=$1
writestr=$2

mkdir -p "$(dirname "$writefile")"

echo "$writestr" > "$writefile"

if [ $? -ne 0 ]; then
echo "Error: Could not create file '$writefile'."
exit 1
fi
