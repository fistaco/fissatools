#!/bin/bash
ip=$1
filepath=$2
# Set IFS to newline so `cat` returns contents line by line
IFS="
"

i=0
for filename in $(cat $filepath); do
    echo "Trying to get $filename"
    tftp $ip -l -m binary -c get "$filename" "$(echo $filename | rev | cut -d "/" -f 1 | rev)_$i" | grep -v "does not exist"
    ((i++))
done

# Cleanup
for filename in $(ls); do
    if [[ $(du -h $filename | cut -f 1) == '0' ]]; then
        rm $filename
    fi
done
