#!/bin/bash

verifica_ip() {
    nume=$1
    ip=$2
    dns=$3
    ip_dns=$(nslookup "$nume" "$dns" | awk '/^Name:/{gasit=1; next} gasit && /^Address:/{print $2}')
    if [[ "$ip" != "$ip_dns" ]]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
}

cat /etc/hosts | while read -r ip nume rest
do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi
    verifica_ip "$nume" "$ip" "8.8.8.8"
done
echo "Modificare reazilata de Bobe Teodor-Mihai"
