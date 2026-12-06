#!/bin/bash
# Daily job: refresh master playlist from GitHub, push it to active links, blank out expired ones.
SUBS=/var/www/subs
curl -fsSL https://raw.githubusercontent.com/g13065469-alt/my-tv/main/my-tv.m3u -o $SUBS/master.m3u.new && mv $SUBS/master.m3u.new $SUBS/master.m3u
TODAY=$(date +%F)
touch $SUBS/registry.txt
while read -r TOKEN NAME EXP; do
  [ -z "$TOKEN" ] && continue
  if [[ "$EXP" < "$TODAY" ]]; then
    printf '#EXTM3U\n' > "$SUBS/$TOKEN.m3u"
  else
    cp $SUBS/master.m3u "$SUBS/$TOKEN.m3u"
  fi
done < $SUBS/registry.txt
