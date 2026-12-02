#!/bin/bash

# Use this to find the origin IP hiding behind WAF like Cloudflare, Akamai, AWS Cloudfront, etc.

NAME=domain.com #CHANGE THIS TO YOUR TARGET
for i in $(seq 130 163); do #CHANGE NUMBER ACCORDING TO USE CASE, EXAMPLE seq 1 254 SCANS THE WHOLE /24 RANGE APART FROM NETWORK AND BROADCAST ADDRESSES
  ip=192.168.0.$i #CHANGE THIS TO A PUBLIC IP ADDRESS RANGE. YOU GOTTA GUESS THIS ONE USING OSINT ;)
  code=$(curl -s -m 4 -o /dev/null -w '%{http_code}' --resolve $NAME:443:$ip https://$NAME/)
  [[ "$code" != "000" ]] && echo "$ip  HTTP $code"
done
