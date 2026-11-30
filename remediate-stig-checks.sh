#!/bin/bash
# Remediation for 3 DISA STIG (Ubuntu 24.04 v1r7) checks that FAILED:
#   UBTU-24-300022  remote X connections (SSH X11Forwarding) must be disabled
#   UBTU-24-700120  /var/log must be mode 0755 or less permissive
#   UBTU-24-100400  the auditd package must be installed (and running)
set -e

echo "=== UBTU-24-300022: disable SSH X11 forwarding ==="
sudo cp /etc/ssh/sshd_config "/etc/ssh/sshd_config.bak.$(date +%F-%H%M)"
if grep -qE '^[#[:space:]]*X11Forwarding' /etc/ssh/sshd_config; then
  sudo sed -i -E 's/^[#[:space:]]*X11Forwarding.*/X11Forwarding no/' /etc/ssh/sshd_config
else
  echo "X11Forwarding no" | sudo tee -a /etc/ssh/sshd_config >/dev/null
fi
for f in /etc/ssh/sshd_config.d/*.conf; do
  [ -f "$f" ] && sudo sed -i -E 's/^[[:space:]]*X11Forwarding.*/X11Forwarding no/' "$f"
done
sudo sshd -t && sudo systemctl restart ssh   # test config first so you don't lock yourself out

echo "=== UBTU-24-700120: /var/log permissions ==="
sudo chmod 0755 /var/log

echo "=== UBTU-24-100400: install and start auditd ==="
sudo apt install -y auditd
sudo systemctl enable --now auditd

echo "--- Verification ---"
sudo sshd -T | grep -i '^x11forwarding'      # expect: x11forwarding no
stat -c "%n %a" /var/log                      # expect: /var/log 755
systemctl is-active auditd                    # expect: active
