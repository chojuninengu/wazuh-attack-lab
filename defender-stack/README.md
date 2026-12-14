# Defender Stack

The "seriously protected" machine - a free/open-source stack approximating
commercial EDR/AV coverage, fully wired into Wazuh. See
`../docs/hardened-defender-stack.md` for the full architecture writeup.

## Before first run

`yara-rules/eicar.yar` is already included for testing. To add broad community rulesets:

```bash
git submodule add https://github.com/Yara-Rules/rules.git defender-stack/yara-rules/community
```

## Setup

```bash
vagrant up
ansible-playbook -i inventory.ini ansible/harden-endpoint.yml \
  -e wazuh_manager_ip=192.168.56.5
```

## Test it

Drop the industry-standard benign AV test file (safe, not real malware -
every AV engine is designed to flag it):

```bash
vagrant ssh defender -c \
  "echo 'X5O!P%@AP[4\PZX54(P^)7CC)7}\$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!\$H+H*' > /tmp/eicar.txt"
```

Watch `/var/ossec/logs/active-responses.log` on the defender VM:

```bash
vagrant ssh defender -c "sudo tail -n 10 /var/ossec/logs/active-responses.log && sudo ls -la /var/ossec/quarantine/"
```

**Expected output:**
```text
yara-scan.sh: scanning /tmp/eicar.txt
yara-scan.sh: MATCH on /tmp/eicar.txt -> EICAR_Test_File /tmp/eicar.txt
QUARANTINE_ACTION file=/tmp/eicar.txt moved_to=/var/ossec/quarantine/<timestamp>_eicar.txt match="EICAR_Test_File /tmp/eicar.txt"
```
And in the Wazuh dashboard (`https://192.168.56.5:443`), rule **100200** (level 15) fires for `defender-target`.

To trigger a full-machine YARA-X scan manually (also scheduled daily via `/etc/cron.d/yara-x-full-scan`):

```bash
vagrant ssh defender -c "sudo /usr/local/bin/yara-x-full-scan.sh && sudo tail -n 10 /var/log/yara-x-scan.log"
```
