# Wazuh Attack Lab

[![Hits](https://hits.sh/github.com/chojuninengu/wazuh-attack-lab.svg?label=Visitors&color=0055a5)](https://hits.sh/github.com/chojuninengu/wazuh-attack-lab)
[![Wazuh](https://img.shields.io/badge/Wazuh-4.14.11-00a9e0?logo=wazuh&logoColor=white)](https://wazuh.com/)
[![YARA-X](https://img.shields.io/badge/YARA--X-1.25.0-orange)](https://github.com/VirusTotal/yara-x)
[![Stack](https://img.shields.io/badge/Lab-VirtualBox%20%7C%20Vagrant%20%7C%20Ansible-blue)](#architecture)
[![Network](https://img.shields.io/badge/Network-Isolated%20Host--Only-red)](#ground-rules)

A self-hosted, fully local attack/defense training lab. Spin up intentionally
vulnerable targets, attack them from Kali Linux, and watch the detections fire
in Wazuh. Every scenario closes the loop:

**Attack -> Log -> Detect -> Explain**

> **Safety first:** Everything here runs on an isolated, host-only virtual
> network (`192.168.56.0/24`). Nothing in this repository is meant to be pointed
> at the public internet or any system you do not own.

---

## Why this exists

Most "learn to hack" resources stop at *"here is how to exploit X"* and most
blue-team tutorials stop at *"here is how to write a SIEM rule"* - they rarely
connect the two. This lab lets you run a real (sandboxed) attack, trace the
exact log line it generated, see the Wazuh alert fire, and read or tune the rule
that caught it.

## Architecture

```
+-------------------------------------------------------+
|   VirtualBox Host-Only Network (192.168.56.0/24)      |
|                                                       |
|   +-------------+    +-------------+    +----------+  |
|   |    Kali     |--->|   Target    |--->|  Wazuh   |  |
|   | 192.168.56.10    | .20 - .30   |    |192.168.56.5 |
|   +-------------+    +-------------+    +----------+  |
+-------------------------------------------------------+
```

- **Kali (`192.168.56.10`)** - Attacker VM (`nmap`, `hydra`, `sqlmap`, `curl`, Metasploit).
- **Target VMs (`192.168.56.20` - `.30`)** - Vulnerable-by-design targets (DVWA, Juice Shop, Vulhub CVEs, Samba, Redis, Linux privesc) + the hardened Defender Stack.
- **Wazuh Manager (`192.168.56.5`)** - Docker single-node Wazuh `v4.14.11` stack (`ansible/wazuh-manager.yml`), or point agents at your own Helm/K8s Wazuh manager via `-e wazuh_manager_ip=<ip>`.

Every target VM gets `wazuh-agent` installed via [ansible/wazuh-agent.yml](ansible/wazuh-agent.yml) so all attack telemetry flows back to the central dashboard at `https://192.168.56.5:443` (`admin` / `SecretPassword`).

---

## Quick start

```bash
git clone https://github.com/chojuninengu/wazuh-attack-lab.git
cd wazuh-attack-lab

# 1. Start Kali + Wazuh Manager (v4.14.11)
vagrant up kali wazuh-manager

# 2. Spin up Scenario 01 and enroll its Wazuh agent
cd scenarios/01-ssh-bruteforce
vagrant up
ansible-playbook -i inventory.ini ../../ansible/wazuh-agent.yml \
  -e wazuh_manager_ip=192.168.56.5
```

Then follow each scenario's `README.md` for copy-pasteable attack commands, expected outputs, and Wazuh rule verification.

---

## Built labs & scenarios

| # | Scenario | Target IP | Primary Detection | Status |
|---|---|---|---|---|
| 01 | [SSH Brute-Force](scenarios/01-ssh-bruteforce/README.md) | `192.168.56.20` | Rules `5503`, `5760`, `5712`, `100100`/`100101` | 🟢 Verified |
| 02 | [DVWA SQL Injection](scenarios/02-dvwa-sqli/README.md) | `192.168.56.21` | Rules `31103`, `100300` (lvl 12), `100301` (lvl 13) | 🟢 Verified |
| 03 | [Log4Shell (CVE-2021-44228)](scenarios/03-vulhub-log4shell/README.md) | `192.168.56.22` | Rule `100400` (lvl 14, JNDI lookup) | ⚪ Unverified |
| 04 | [SMB Enumeration & Weak Creds](scenarios/04-metasploitable-smb/README.md) | `192.168.56.23` | Samba + `journald` auth logs | ⚪ Unverified |
| 05 | [OWASP Juice Shop Login Bypass](scenarios/05-juiceshop-web/README.md) | `192.168.56.24` | Rules `31103`, `100300` (Nginx proxy) | ⚪ Unverified |
| 06 | [DVWA Reflected XSS](scenarios/06-dvwa-xss/README.md) | `192.168.56.25` | Rule `31105` (XSS attempt) | ⚪ Unverified |
| 07 | [DVWA OS Command Injection](scenarios/07-dvwa-cmd-injection/README.md) | `192.168.56.26` | Rules `31104`, `100500` (lvl 12) | ⚪ Unverified |
| 08 | [DVWA File Upload RCE](scenarios/08-dvwa-file-upload/README.md) | `192.168.56.27` | FIM rule `554` + Apache access log | ⚪ Unverified |
| 09 | [Unauthenticated Redis Access](scenarios/09-redis-unauth/README.md) | `192.168.56.28` | SCA + syscollector + `redis-server.log` | ⚪ Unverified |
| 10 | [Linux SUID Privilege Escalation](scenarios/10-suid-privesc/README.md) | `192.168.56.29` | `auditd` `80790` + rule `100600` (lvl 13) | ⚪ Unverified |
| 71 | [Defender Stack (EICAR + YARA-X)](defender-stack/README.md) | `192.168.56.30` | FIM + YARA-X `v1.25.0` + Quarantine (`100200` lvl 15) | 🟢 Verified |

See [docs/scenario-index.md](docs/scenario-index.md) for the full 200-scenario catalog and [LEARNING_PATH.md](LEARNING_PATH.md) for a guided curriculum.

---

## Verification & Contributing

- **Verification badges:** Every built scenario is tracked in [docs/scenario-index.md](docs/scenario-index.md) per [TESTING.md](TESTING.md).
- **Contributing:** See [CONTRIBUTING.md](CONTRIBUTING.md) for the scenario folder template and [CONTRIBUTORS.md](CONTRIBUTORS.md) to credit yourself as an author or tester.
- **AI Agent Guardrails:** [AGENTS.md](AGENTS.md) (imported by [CLAUDE.md](CLAUDE.md)) enforces isolated-network-only and vulnerable-by-design-only rules.

## Ground rules

1. **Isolated network only.** Host-only or internal VirtualBox network, never bridged.
2. **Vulnerable-by-design targets only.** Metasploitable, DVWA, Juice Shop, Vulhub, or equivalent - never live malware samples or real-world C2 frameworks.
3. **Every scenario must produce a Wazuh detection.** If an attack does not generate a log Wazuh can alert on, add the missing log source or custom rule.
