#!/bin/bash
if [[ $# -lt 2 ]]
then
    echo "Usage: url_brute_old_tls.sh ip:port wordlist"
    exit
fi

host=$1
wordlist=$2
i=0
n=$(wc -l $wordlist | cut -d " " -f 1)

for word in $(cat $wordlist)
do
    response=$(echo -e "GET /$word HTTP/1.1\nConnection: close\n\n" | openssl 2>&1 s_client -quiet -connect $host)
    if [[ "$response" != *"HTTP/1.1 404"* ]] && [[ "$response" != *"HTTP/1.1 400"* ]]
    then
        status=$(echo $response | grep -P -o "HTTP/1.1 \d+")
        echo "Found /$word (status: $status)"
    fi

    ((i++))
    echo -ne "Progress: $i/$n   \r"
done
