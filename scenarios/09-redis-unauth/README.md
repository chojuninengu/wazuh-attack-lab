# Scenario 09: Unauthenticated Redis Access & Config Abuse

**MITRE ATT&CK technique:** T1078 / T1190 - Unauthenticated Service Exposure
**Target:** Redis bound to `0.0.0.0:6379` with `protected-mode no` and no password
**Difficulty:** beginner

## Setup

```bash
cd scenarios/09-redis-unauth
vagrant up
ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i inventory.ini ../../ansible/wazuh-agent.yml \
  -e wazuh_manager_ip=192.168.56.5
```

Wire `/var/log/redis/redis-server.log` into `/var/ossec/etc/ossec.conf` on `redis-host`:

```bash
vagrant ssh redis-host -c "
sudo sed -i 's|</ossec_config>|  <localfile>\n    <log_format>syslog</log_format>\n    <location>/var/log/redis/redis-server.log</location>\n  </localfile>\n</ossec_config>|' /var/ossec/etc/ossec.conf
sudo systemctl restart wazuh-agent
"
```

## Attack walkthrough (from Kali)

1. **Discover the exposed Redis port:**
   ```bash
   nmap -p 6379 -sV 192.168.56.28
   ```
   **Expected output:** `6379/tcp open redis Redis key-value store`

2. **Connect without authentication and read server info:**
   ```bash
   redis-cli -h 192.168.56.28 info server | head -n 10
   ```
   *(If `redis-cli` is missing on Kali: `sudo apt update && sudo apt install -y redis-tools`.)*
   **Expected output:** `# Server` followed by `redis_version:...`

3. **Write a test key and inspect `CONFIG`:**
   ```bash
   redis-cli -h 192.168.56.28 set lab_test "unauth_access_confirmed"
   redis-cli -h 192.168.56.28 config get dir
   ```
   **Expected output:** `OK`, then `dir` -> `/var/lib/redis`.

## What Wazuh should show

- Wazuh's **SCA** (`CIS Ubuntu 22.04`) and **syscollector** inventory flag open port `6379`, and `/var/log/redis/redis-server.log` records client/config events (`CONFIG` / `SAVE`).
- Filter **Security Events** by `agent.name: redis-target`.

## Cleanup

```bash
vagrant destroy -f
```
