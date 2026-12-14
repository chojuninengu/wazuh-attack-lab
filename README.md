# Wazuh Attack Lab

A self-hosted, fully local attack/defense training lab. Spin up intentionally
vulnerable targets, attack them from Kali, and watch the detections fire in
Wazuh. Every scenario is a reproducible "attack → log → detect → learn" loop.

**Everything here runs on an isolated, host-only virtual network. Nothing in
this repo is meant to be pointed at the public internet or any system you
don't own.**

## Why this exists

Most "learn to hack" resources either stop at "here's how to exploit X" or
stop at "here's how to write a SIEM rule" - they rarely close the loop. This
repo is the loop: attack a real (but sandboxed) vulnerability, confirm Wazuh
actually caught it, and read the rule that caught it.

## Architecture

```
┌─────────────────────────────────────────────────┐
│  VirtualBox Host-Only Network (192.168.56.0/24)  │
│                                                   │
│   ┌───────────┐   ┌───────────┐   ┌───────────┐  │
│   │   Kali    │──▶│  Target   │   │  Wazuh    │  │
│   │ (attacker)│   │  VM(s)    │──▶│  Manager  │  │
│   └───────────┘   └───────────┘   └───────────┘  │
│                                                   │
└─────────────────────────────────────────────────┘
```

- **Kali** - attacker box (nmap, Metasploit, Burp Suite, sqlmap, etc.)
- **Target VMs** - one per scenario: Metasploitable2/3, DVWA, Juice Shop,
  Vulhub containers (reproducing specific CVEs in a sandboxed, disposable way)
- **Wazuh Manager** - you likely already have a Helm/K8s deployment of this;
  a lightweight Docker-based manager is also provided for a pure-VirtualBox
  setup (`ansible/wazuh-manager.yml`)

Every target VM gets the Wazuh agent installed via Ansible, so every
exploit you run produces logs that flow back to a central dashboard.

## Quick start

```bash
git clone <your-repo-url>
cd wazuh-attack-lab
vagrant up kali wazuh-manager
cd scenarios/01-ssh-bruteforce
vagrant up
ansible-playbook -i inventory.ini ../../ansible/wazuh-agent.yml -e wazuh_manager_ip=192.168.56.5
```

Then open each scenario's `README.md` for the attack walkthrough.

## Scenario index

The full catalog - 100 outlined scenarios across web, network, AD,
privesc, detection engineering, malware analysis, binary exploitation,
forensics, mobile, and cloud - lives in `docs/scenario-index.md`. Not all
100 are built yet; each entry is either `[built]` (a complete folder
under `scenarios/`) or an open idea ready to be claimed.

New to the repo? Start with `LEARNING_PATH.md` for a suggested order
instead of jumping in at random.

## Verification status

Every built scenario carries a status badge (🟢 verified / 🟡
needs-retest / 🔴 broken / ⚪ unverified) tracked in
`docs/scenario-index.md`. See `TESTING.md` for what verification means
and how to become a tester.

## Working with AI coding agents on this repo

`AGENTS.md` briefs any AI agent (Claude Code, Copilot, Cursor, etc.) on
this repo's conventions, the research-before-writing requirement for any
command or CVE reference, and the non-negotiable guardrails (isolated
network only, vulnerable-by-design targets only). `CLAUDE.md` is a thin
pointer to the same file for Claude Code's legacy lookup.

## Ground rules

1. **Isolated network only.** Host-only or internal VirtualBox network,
   never bridged.
2. **Vulnerable-by-design targets only.** Metasploitable, DVWA, Juice Shop,
   Vulhub (reproduces specific CVEs in disposable containers) - never live
   malware samples or real-world C2 frameworks pulled from the wild.
3. **Every scenario must produce a Wazuh detection.** If an attack doesn't
   generate a log Wazuh can alert on, the scenario isn't done - add the
   missing log source or custom decoder/rule.

## Contributing

See `CONTRIBUTING.md`. Each new scenario needs: a Vagrantfile (or Vulhub
compose reference), an Ansible playbook, a README with attack steps, and a
Wazuh rule (new or confirmed-existing) that fires on it. See
`TESTING.md` for how a scenario gets verified, and `CONTRIBUTORS.md` to
credit yourself as an author or tester.
