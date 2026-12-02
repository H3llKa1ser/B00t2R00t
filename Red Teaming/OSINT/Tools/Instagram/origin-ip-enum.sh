#!/bin/bash

# Use this to find the origin IP hiding behind WAF like Cloudflare, Akamai, AWS Cloudfront, etc.

NAME=domain.com #CHANGE THIS TO YOUR TARGET
for i in $(seq 130 163); do
  ip=192.168.0.$i #CHANGE THIS TO A PUBLIC IP ADDRESS RANGE
  code=$(curl -s -m 4 -o /dev/null -w '%{http_code}' --resolve $NAME:443:$ip https://$NAME/)
  [[ "$code" != "000" ]] && echo "$ip  HTTP $code"
done
