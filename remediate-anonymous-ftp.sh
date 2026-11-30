#!/bin/bash
# Remediation: Anonymous FTP Enabled (vsftpd)
# Tenable finding: 10079 Anonymous FTP Enabled
# Fix: set anonymous_enable=NO and restart vsftpd.
set -e
CONF="/etc/vsftpd.conf"
echo "=== Setting BEFORE fix ==="
grep -n "anonymous_enable" "$CONF" || true

sudo cp "$CONF" "$CONF.bak.$(date +%F-%H%M)"      # backup first
if grep -q "^[[:space:]]*anonymous_enable=" "$CONF"; then
  sudo sed -i 's/^[[:space:]]*anonymous_enable=.*/anonymous_enable=NO/' "$CONF"
else
  echo "anonymous_enable=NO" | sudo tee -a "$CONF" >/dev/null
fi
sudo systemctl restart vsftpd

echo "=== Verify AFTER fix (should show anonymous_enable=NO) ==="
grep -n "anonymous_enable" "$CONF"
echo "Anonymous FTP remediation done."
