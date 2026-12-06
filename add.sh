#!/bin/bash
# usage: add.sh <name> <days>   -> prints a personal subscription link
NAME="$1"; DAYS="${2:-30}"
TOKEN=$(head -c 12 /dev/urandom | od -An -tx1 | tr -d ' \n')
EXP=$(date -d "+$DAYS days" +%F)
cp /var/www/subs/master.m3u "/var/www/subs/$TOKEN.m3u"
echo "$TOKEN $NAME $EXP" >> /var/www/subs/registry.txt
echo "http://148.135.85.242:8080/$TOKEN.m3u"
echo "name: $NAME, expires: $EXP"
