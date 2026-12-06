#!/bin/bash

cat /etc/hosts | while read  -r ip nume rest
do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
	continue
    fi
    ip_dns=$(nslookup "$nume" 8.8.8.8 | awk '/Name:/{gasit=1; nest} gasit && /^Address:{print $2}')
    if [[ "$ip" != "$ip_dns" ]]; then
	echo "Bogus IP for $nume in /etc/hosts!"
    fi
done

