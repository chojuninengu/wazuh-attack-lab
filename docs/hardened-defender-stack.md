# Hardened Defender Stack

A fully free/open-source endpoint protection stack wired into Wazuh,
approximating the layers a commercial EDR/AV suite (Bitdefender, CrowdStrike,
etc.) gives you:

| Commercial AV/EDR feature | Free equivalent here |
|---|---|
| Real-time file scanning | ClamAV (`clamd` daemon + on-access via FIM trigger) |
| Behavioral/signature malware detection | YARA rules, triggered automatically on file changes |
| File integrity monitoring | Wazuh `syscheck` (built-in FIM) |
| Network intrusion detection | Suricata (IDS mode, Emerging Threats Open ruleset) |
| Automated quarantine | Wazuh Active Response executing a quarantine script |
| Centralized alerting/dashboard | Wazuh manager + dashboard (you already run this) |

## How it fits together

```
File created/modified on disk
        │
        ▼
Wazuh syscheck (FIM) detects the change ──▶ generates alert
        │
        ▼
Wazuh Active Response triggers ──▶ active-response/yara-scan.sh
        │
        ▼
YARA scans the changed file against yara-rules/*.yar
        │
        ├── Match found ──▶ quarantine script moves file, raises
        │                    a high-severity Wazuh alert
        │
        └── No match ──▶ optionally also run clamscan as second opinion
```

Suricata runs independently as a network IDS, watching the lab's
host-only interface; its `eve.json` output is ingested by the Wazuh agent
as a log source, so network-layer alerts (known exploit signatures,
C2-style traffic patterns from Atomic Red Team tests) land in the same
dashboard as the file-layer alerts above.

## Setup

```bash
cd defender-stack
vagrant up
ansible-playbook -i inventory.ini ansible/harden-endpoint.yml \
  -e wazuh_manager_ip=192.168.56.5
```

This provisions a VM at `192.168.56.30` with ClamAV, YARA, Suricata, and
Wazuh's FIM + active response wiring already configured. Point your
attack scenarios (from `scenarios/`) at this machine instead of a bare
Metasploitable/DVWA box to see the *defended* side of the same attacks —
e.g. drop an EICAR file or run scenario 44's toy encryptor against it and
watch the full detection → quarantine chain fire.

## Where the YARA rules come from

Don't write malware-family-specific rules from scratch. Use established,
actively maintained public rule sets instead:
- Yara-Rules project (community-maintained, broad coverage)
- Florian Roth's `signature-base` (used by many real SOCs)

Clone these into `yara-rules/` as a git submodule rather than committing
rule files directly, so updates stay current:
```bash
git submodule add https://github.com/Yara-Rules/rules.git yara-rules/community
```

## Tuning expectations

Out of the box this will be noisy — FIM + YARA scanning everything that
changes will flag plenty of benign activity (package manager updates,
log rotation). Budget time for writing `<ignore>` paths in `syscheck`
config and allowlisting known-good hashes. This tuning process is itself
one of the most realistic and valuable parts of the exercise — it's what
real detection engineers spend most of their time doing.
