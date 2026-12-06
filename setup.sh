#!/bin/bash
set -e
R="https://raw.githubusercontent.com/g13065469-alt/my-tv/main"
mkdir -p /var/www/subs /opt/subs
curl -fsSL $R/my-tv.m3u -o /var/www/subs/master.m3u
curl -fsSL $R/server.py -o /opt/subs/server.py
curl -fsSL $R/add.sh -o /opt/subs/add.sh
curl -fsSL $R/daily.sh -o /opt/subs/daily.sh
curl -fsSL $R/subs.service -o /etc/systemd/system/subs.service
chmod +x /opt/subs/add.sh /opt/subs/daily.sh
touch /var/www/subs/registry.txt
systemctl daemon-reload
systemctl enable --now subs
(crontab -l 2>/dev/null | grep -v daily.sh; echo "0 4 * * * /opt/subs/daily.sh") | crontab -
echo "=== TEST LINK (valid 1 day) ==="
bash /opt/subs/add.sh test 1
