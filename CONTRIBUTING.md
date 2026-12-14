# Contributing a scenario

We're building toward ~50 scenarios. Each one is self-contained and follows
the same shape so people can jump between them without relearning structure.

## Folder layout for a new scenario

```
scenarios/NN-short-name/
├── README.md          # attack walkthrough + expected detection
├── Vagrantfile         # or docker-compose.yml if based on Vulhub
├── inventory.ini        # Ansible inventory for this scenario's hosts
└── notes.md            # optional: your own findings, false-positive notes
```

## Scenario README template

```markdown
# Scenario NN: <name>

**MITRE ATT&CK technique:** T####  <name>
**Target:** <software + version, e.g. DVWA low security, or Vulhub path>
**Difficulty:** beginner / intermediate / advanced

## Setup
1. `vagrant up` (or `docker compose up -d` for Vulhub-based scenarios)
2. Confirm the Wazuh agent is reporting: `systemctl status wazuh-agent`

## Attack walkthrough
Step-by-step, with actual commands (nmap, sqlmap, msfconsole, curl, Burp).

## What Wazuh should show
- Which rule ID fires (link to wazuh-rules/<file>.xml if custom)
- Screenshot or sample alert JSON
- Expected alert level / severity

## Cleanup
`vagrant destroy` / `docker compose down -v`
```

## Requirements to merge

- [ ] Runs entirely on the isolated host-only network (no public IPs, no
      internet-facing listeners)
- [ ] Target is vulnerable-by-design (Metasploitable, DVWA, Juice Shop,
      bWAPP, Vulhub, or an equivalent intentionally-vulnerable project) -
      not a live malware sample, leaked exploit kit, or real-world C2 panel
- [ ] Produces at least one Wazuh alert; the rule ID and expected log
      source are documented
- [ ] Includes teardown instructions (nothing should linger running)

## Good sources for new scenario ideas

- Vulhub (https://github.com/vulhub/vulhub) - huge catalog of dockerized
  real CVEs, MIT licensed, easy to adapt
- MITRE ATT&CK matrix - pick an underused technique and find a safe way
  to reproduce it
- OWASP Top 10 - each category maps to a DVWA/Juice Shop/bWAPP module
