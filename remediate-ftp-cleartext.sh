#!/bin/bash
# Remediation: FTP Supports Cleartext Authentication
# Tenable findings: 34324 FTP Cleartext Authentication (also clears 10092 FTP Server Detection)
# Fix: remove the vsftpd FTP server (use SFTP over SSH instead).
set -e
echo "=== Port 21 BEFORE fix ==="
sudo ss -tulpn | grep ":21 " || echo "(nothing on port 21)"

sudo systemctl stop vsftpd 2>/dev/null || true
sudo apt purge -y vsftpd

echo "=== Verify AFTER fix (should print nothing on port 21) ==="
sudo ss -tulpn | grep ":21 " || echo "Port 21 closed."
echo "FTP cleartext remediation done."
