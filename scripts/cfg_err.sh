grep -a "Error on line" /var/log/sway.log | tail -5
echo "--- config autostart section ---"
sed -n '1,30p' /etc/sway/config