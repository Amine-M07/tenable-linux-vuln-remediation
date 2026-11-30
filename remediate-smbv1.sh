#!/bin/bash
# Remediation: SMBv1 enabled + SMB Signing not required (Samba)
# Tenable finding: 57608 SMB Signing not required
# Fix: block SMBv1 (require SMB2 or newer) and make SMB signing mandatory.
set -e
CONF="/etc/samba/smb.conf"
echo "=== Settings BEFORE fix ==="
testparm -s 2>/dev/null | grep -Ei "server min protocol|server signing" || echo "(not set)"

sudo cp "$CONF" "$CONF.bak.$(date +%F-%H%M)"      # backup first
sudo sed -i '/^[[:space:]]*server min protocol[[:space:]]*=.*/d' "$CONF"
sudo sed -i '/^[[:space:]]*server signing[[:space:]]*=.*/d' "$CONF"
sudo sed -i '0,/^\[global\]/s//[global]\n   server min protocol = SMB2_10\n   server signing = mandatory/' "$CONF"
sudo systemctl restart smbd

echo "=== Verify AFTER fix (should show SMB2_10 and mandatory) ==="
testparm -s 2>/dev/null | grep -Ei "server min protocol|server signing"
echo "SMBv1 / SMB signing remediation done."
