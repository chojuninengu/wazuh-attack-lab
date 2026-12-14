# Scenario 01 Notes

## 2026-12-14 — Replaced `rapid7/metasploitable2` with `generic/ubuntu2204`

- **Symptom:** `vagrant up` failed with `404 Not Found` for `https://vagrantcloud.com/rapid7/metasploitable2`.
- **Root cause:** Rapid7 never published an official Metasploitable 2 Vagrant box on Vagrant Cloud (only a standalone Ubuntu 8.04 VMDK/ZIP), and community boxes have been removed. Additionally, an Ubuntu 8.04 guest cannot run `ansible/wazuh-agent.yml` (`python3`, `systemd`, and `wazuh-agent` 4.14).
- **Fix:** Switched `scenarios/01-ssh-bruteforce/Vagrantfile` to `generic/ubuntu2204` (which is already cached locally from the base lab) and added a shell provisioner that disables broken `systemd-resolved` `DNSSEC=yes`, creates `msfadmin:msfadmin`, and enables SSH password authentication.
