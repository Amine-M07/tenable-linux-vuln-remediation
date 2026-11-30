# Programmatic Vulnerability Remediations – Linux (Ubuntu 24.04)

## Remediations Table

| Tenable PluginID | CVE | Description | Language | Link |
|---|---|---|---|---|
| 155999 / 156327 / 306549 / 156057 / 156183 / 282519 / 306550 / 327598 | CVE-2021-44228 (Log4Shell) + others | Apache Log4j 2.14.1 (8 findings) - Remove Vulnerable JAR | Bash | [View Remediation](#1-apache-log4j-log4shell---remove-vulnerable-jar) |
| 194474 / 201043 / 327000 | See USN-6756-1, USN-6852-1, USN-8543-1 | Ubuntu less & Wget Vulnerabilities - Upgrade Packages | Bash | [View Remediation](#2-less--wget-vulnerabilities---upgrade-packages) |
| 10079 | N/A | Anonymous FTP Enabled - Disable Anonymous Login | Bash | [View Remediation](#3-anonymous-ftp---disable) |
| 57608 | N/A | SMB Signing Not Required + SMBv1 Enabled - Enforce Signing & Block SMBv1 | Bash | [View Remediation](#4-smbv1--smb-signing---block-smbv1-and-require-signing) |
| N/A (DISA STIG) | N/A | STIG UBTU-24-300022 / 700120 / 100400 - X11 Forwarding, /var/log Permissions, auditd | Bash | [View Remediation](#5-disa-stig-checks---x11-varlog-auditd) |

---

## Remediation Commands

### 1. Apache Log4j (Log4Shell) - Remove Vulnerable JAR

Bash script: [remediate-log4j.sh](https://github.com/Amine-M07/tenable-linux-vuln-remediation/blob/main/remediate-log4j.sh)

Run in the **terminal**:
```bash
wget https://raw.githubusercontent.com/Amine-M07/tenable-linux-vuln-remediation/refs/heads/main/remediate-log4j.sh && chmod +x ./remediate-log4j.sh && sudo ./remediate-log4j.sh
```

Verify with:
```bash
sudo find / -xdev -name "log4j-*2.14.1*.jar" 2>/dev/null
```

It should return **nothing**.

---

### 2. less & Wget Vulnerabilities - Upgrade Packages

Bash script: [remediate-cve-vulnerabilities.sh](https://github.com/Amine-M07/tenable-linux-vuln-remediation/blob/main/remediate-cve-vulnerabilities.sh)

Run in the **terminal**:
```bash
wget https://raw.githubusercontent.com/Amine-M07/tenable-linux-vuln-remediation/refs/heads/main/remediate-cve-vulnerabilities.sh && chmod +x ./remediate-cve-vulnerabilities.sh && sudo ./remediate-cve-vulnerabilities.sh
```

Verify with:
```bash
dpkg -l less wget | grep ^ii
apt-mark showhold
```

Packages should show the **latest versions**, and `apt-mark showhold` should return **nothing**.

---

### 3. Anonymous FTP - Disable

Bash script: [remediate-anonymous-ftp.sh](https://github.com/Amine-M07/tenable-linux-vuln-remediation/blob/main/remediate-anonymous-ftp.sh)

Run in the **terminal**:
```bash
wget https://raw.githubusercontent.com/Amine-M07/tenable-linux-vuln-remediation/refs/heads/main/remediate-anonymous-ftp.sh && chmod +x ./remediate-anonymous-ftp.sh && sudo ./remediate-anonymous-ftp.sh
```

Verify with:
```bash
grep anonymous_enable /etc/vsftpd.conf
```

It should return **anonymous_enable=NO**.

---

### 4. SMBv1 & SMB Signing - Block SMBv1 and Require Signing

Bash script: [remediate-smbv1.sh](https://github.com/Amine-M07/tenable-linux-vuln-remediation/blob/main/remediate-smbv1.sh)

Run in the **terminal**:
```bash
wget https://raw.githubusercontent.com/Amine-M07/tenable-linux-vuln-remediation/refs/heads/main/remediate-smbv1.sh && chmod +x ./remediate-smbv1.sh && sudo ./remediate-smbv1.sh
```

Verify with:
```bash
testparm -s 2>/dev/null | grep -Ei "server min protocol|server signing"
```

It should return **server min protocol = SMB2_10** and **server signing = mandatory**.

---

### 5. DISA STIG Checks - X11, /var/log, auditd

Bash script: [remediate-stig-checks.sh](https://github.com/Amine-M07/tenable-linux-vuln-remediation/blob/main/remediate-stig-checks.sh)

Run in the **terminal**:
```bash
wget https://raw.githubusercontent.com/Amine-M07/tenable-linux-vuln-remediation/refs/heads/main/remediate-stig-checks.sh && chmod +x ./remediate-stig-checks.sh && sudo ./remediate-stig-checks.sh
```

Verify with:
```bash
sudo sshd -T | grep x11forwarding
stat -c "%a" /var/log
systemctl is-active auditd
```

They should return **x11forwarding no**, **755** (or less), and **active**.
