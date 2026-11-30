#!/bin/bash
# Remediation: Apache Log4j 2.14.1 (Log4Shell, CVE-2021-44228)
# Tenable findings: Apache Log4j < 2.15.0 RCE / Apache Log4j Installed
# Fix: remove the vulnerable log4j jar files planted for the lab.
set -e
echo "=== Log4j files found BEFORE fix ==="
sudo find / -xdev -name "log4j-*2.14.1*.jar" 2>/dev/null || true

sudo rm -f /usr/share/java/log4j-core-2.14.1.jar \
           /usr/share/java/log4j-api-2.14.1.jar \
           /opt/legacy-app/lib/log4j-core-2.14.1.jar \
           /opt/legacy-app/lib/log4j-api-2.14.1.jar

echo "=== Verify AFTER fix (should print nothing below) ==="
sudo find / -xdev -name "log4j-*2.14.1*.jar" 2>/dev/null || true
echo "Log4j remediation done."
