# Defender Stack

The "seriously protected" machine — a free/open-source stack approximating
commercial EDR/AV coverage, fully wired into Wazuh. See
`../docs/hardened-defender-stack.md` for the full architecture writeup.

## Before first run

Populate the YARA rules directory (kept empty in git, populate locally):

```bash
cd ../.. # repo root
git submodule add https://github.com/Yara-Rules/rules.git yara-rules/community
```

## Setup

```bash
vagrant up
ansible-playbook -i inventory.ini ansible/harden-endpoint.yml \
  -e wazuh_manager_ip=192.168.56.5
```

## Test it

Drop the industry-standard benign AV test file (safe, not real malware —
every AV engine is designed to flag it):

```bash
vagrant ssh defender -c \
  'curl -o /tmp/eicar.txt https://secure.eicar.org/eicar.com.txt'
```

Watch `/var/ossec/logs/active-responses.log` on the defender VM and the
Wazuh dashboard — you should see FIM detect the new file, YARA (or
ClamAV, depending which ruleset you've populated) flag it, and the
quarantine script move it, all within seconds.
