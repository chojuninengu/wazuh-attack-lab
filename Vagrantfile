# -*- mode: ruby -*-
# Base lab: Kali attacker box + Wazuh manager.
# Target VMs live in scenarios/*/Vagrantfile and join the same
# host-only network defined here (192.168.56.0/24).

LAB_NETWORK = "192.168.56.0/24"

Vagrant.configure("2") do |config|

  config.vm.define "kali" do |kali|
    kali.vm.box = "kalilinux/rolling"
    kali.vm.hostname = "kali-attacker"
    kali.vm.network "private_network", ip: "192.168.56.10"
    kali.vm.provider "virtualbox" do |vb|
      vb.memory = 4096
      vb.cpus = 2
      vb.name = "lab-kali-attacker"
    end
    kali.vm.provision "shell", inline: <<-SHELL
      [ -f /usr/share/wordlists/rockyou.txt.gz ] && [ ! -f /usr/share/wordlists/rockyou.txt ] && gunzip -k /usr/share/wordlists/rockyou.txt.gz || true
    SHELL
  end

  config.vm.define "wazuh-manager" do |wz|
    wz.vm.box = "generic/ubuntu2204"
    wz.vm.hostname = "wazuh-manager"
    wz.vm.network "private_network", ip: "192.168.56.5"
    wz.vm.provider "virtualbox" do |vb|
      vb.memory = 4096
      vb.cpus = 2
      vb.name = "lab-wazuh-manager"
    end
    wz.vm.provision "shell", inline: <<-SHELL
      sed -i 's/^DNSSEC=yes/DNSSEC=no/' /etc/systemd/resolved.conf
      systemctl restart systemd-resolved
    SHELL
    wz.vm.provision "ansible" do |ansible|
      ansible.playbook = "ansible/wazuh-manager.yml"
    end
  end

end

# NOTE: if you already run Wazuh via Helm/Kubernetes (as in the
# ADORSYS-GIS deployment style), skip the wazuh-manager VM entirely and
# point each scenario's agent config at that manager's IP instead —
# see ansible/wazuh-agent.yml, var `wazuh_manager_ip`.
