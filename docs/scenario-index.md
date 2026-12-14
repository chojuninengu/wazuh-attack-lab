# Scenario Index

A full outline of candidate scenarios, grouped by category. Entries marked
`[built]` have a complete folder under `scenarios/`. Everything else is a
one-line idea - pick one, open an issue to claim it (see `TESTING.md` for
the verification badges), and follow `CONTRIBUTING.md` to build it out.
Each should target known CVEs or documented weaknesses in
intentionally-vulnerable software (Vulhub, DVWA, Metasploitable, Juice
Shop, bWAPP, or equivalent) - never live malware or real-world exploit
kits.

## Web application (OWASP Top 10 coverage)

1. 🟢 `[built]` SQL injection - DVWA low security
2. ⚪ `[built]` Stored XSS - DVWA / Juice Shop (`scenarios/06-dvwa-xss`)
3. Reflected XSS - bWAPP
4. CSRF - DVWA password change form
5. ⚪ `[built]` Broken authentication - Juice Shop login bypass (`scenarios/05-juiceshop-web`)
6. IDOR (Insecure Direct Object Reference) - Juice Shop basket access
7. ⚪ `[built]` File upload RCE - DVWA unrestricted upload module (`scenarios/08-dvwa-file-upload`)
8. ⚪ `[built]` Command injection - DVWA "exec" module (`scenarios/07-dvwa-cmd-injection`)
9. XML External Entity (XXE) - Juice Shop
10. Server-Side Request Forgery (SSRF) - bWAPP
11. Insecure deserialization - Vulhub (e.g. Fastjson CVEs)
12. Path traversal / LFI - DVWA file inclusion module
13. Security misconfiguration - exposed `.git` directory (Vulhub)
14. Broken access control - Juice Shop admin panel
15. Sensitive data exposure - unencrypted API responses (Juice Shop)
16. Blind SQL injection (time-based) - DVWA medium security
17. HTTP parameter pollution - bWAPP
18. Clickjacking - missing X-Frame-Options (Juice Shop)
19. GraphQL introspection abuse - Vulhub GraphQL target
20. JWT none-algorithm / weak-secret forgery - Juice Shop

## Known CVE reproduction (via Vulhub)

21. ⚪ `[built]` Log4Shell (CVE-2021-44228) (`scenarios/03-vulhub-log4shell`)
22. Spring4Shell (CVE-2022-22965)
23. Drupalgeddon2 (CVE-2018-7600)
24. Struts2 RCE (CVE-2017-5638, the Equifax-class vuln)
25. Shellshock (CVE-2014-6271)
26. Heartbleed (CVE-2014-0160) - TLS info leak
27. ProxyShell-class Exchange RCE (CVE-2021-34473 family)
28. Confluence RCE (CVE-2021-26084)
29. GitLab RCE (CVE-2021-22205)
30. PHPUnit RCE (CVE-2017-9841)
31. Apache Tomcat Ghostcat (CVE-2020-1938)
32. Jenkins script console RCE (unauthenticated Groovy console)
33. Elasticsearch unauthenticated RCE (older unpatched versions, Vulhub)
34. phpMyAdmin RCE via LFI-to-RCE chain (Vulhub)
35. VSFTPD-class backdoor patterns (teaching the Metasploitable2 vsftpd 2.3.4 case in depth)

## Network service exploitation

36. 🟢 `[built]` SSH brute-force - Metasploitable2
37. ⚪ `[built]` SMB / EternalBlue-class (MS17-010) - Metasploitable2 or Samba (`scenarios/04-metasploitable-smb`)
38. FTP anonymous access + backdoor (vsftpd 2.3.4) - Metasploitable2
39. Telnet weak creds - Metasploitable2
40. SNMP community string enumeration
41. ⚪ `[built]` Redis unauthenticated access → RCE / config abuse (`scenarios/09-redis-unauth`)
42. MySQL weak/default creds - Metasploitable2
43. NFS misconfigured share enumeration
44. RDP brute-force (Windows eval VM)
45. DNS zone transfer misconfiguration
46. SMTP open relay abuse
47. VNC weak/no authentication
48. Memcached unauthenticated access / amplification demo (lab-contained only)
49. LDAP anonymous bind enumeration
50. Exposed Docker API (unauthenticated daemon socket over TCP)

## Privilege escalation / post-exploitation

51. ⚪ `[built]` Linux SUID binary abuse (GTFOBins-style, `scenarios/10-suid-privesc`)
52. Cron job privilege escalation
53. Sudo misconfiguration escalation (`sudo -l` abuse)
54. Credential harvesting from world-readable config files
55. Lateral movement via reused SSH keys between lab VMs
56. Writable `/etc/passwd` escalation
57. PATH hijacking privilege escalation
58. Kernel exploit identification workflow (version fingerprint → known CVE, no live 0-day)
59. Windows service misconfiguration escalation (unquoted service path) - eval VM
60. Windows AlwaysInstallElevated misconfiguration - eval VM

## Active Directory (requires your own Windows Server ISO - see docs/windows-lab.md)

61. Building a minimal single-DC AD lab (setup-only scenario)
62. Kerberoasting a service account
63. AS-REP roasting an account with pre-auth disabled
64. BloodHound enumeration of attack paths in the lab domain
65. Pass-the-hash against a domain-joined machine
66. LLMNR/NBT-NS poisoning (Responder) in the isolated lab network
67. GPO abuse for lateral movement (lab domain only)
68. DCSync simulation against the lab's own throwaway DC

## Detection-engineering / non-exploit scenarios

69. Atomic Red Team: T1059 (command/scripting interpreter) simulation
70. Atomic Red Team: T1053 (scheduled task/job) simulation
71. 🟢 `[built]` EICAR test file drop → ClamAV + Wazuh FIM detection (defender-stack)
72. Simulated ransomware *behavior* via a toy self-written encryptor
    (mass file-rename + entropy spike) to tune FIM/YARA detection -
    not a reproduction of any real ransomware family
73. C2 beacon simulation using Atomic Red Team's network modules
74. Log tampering / clearing detection (auditd + Wazuh integrity rules)
75. Fileless execution simulation (PowerShell/bash in-memory techniques
    from Atomic Red Team, not live malware)
76. Suricata signature tuning against Atomic Red Team network tests
77. Wazuh active-response false-positive tuning exercise (deliberately
    noisy FIM paths, teaching allowlist writing)
78. Building a correlation rule: failed-logins-then-success (see
    `wazuh-rules/ssh-bruteforce-success.xml` as the reference example)

## Malware analysis / reverse engineering (static & dynamic, safe samples only)

79. Static analysis basics: strings, file, PE/ELF header inspection on a
    benign-but-obfuscated test binary
80. Dynamic analysis in an isolated sandbox VM (no network egress) using
    a harmless self-written "simulated" sample, not a live family
81. YARA rule writing workshop: write a rule that matches your own toy
    test binary from scenario 80
82. Basic unpacking/de-obfuscation exercise on a deliberately obfuscated
    (but non-malicious) crackme-style binary

## Buffer overflow / binary exploitation (classic, teaching-oriented)

83. Stack-based buffer overflow against an intentionally vulnerable,
    unpatched teaching binary (e.g. a "vulnserver"-style target)
84. Finding the offset with a cyclic pattern (pattern_create/pattern_offset)
85. Bypassing a simple non-ASLR, non-DEP teaching binary to redirect EIP/RIP
86. Shellcode basics against the same teaching binary (lab-only, no
    real-world payload)

## PCAP / network forensics

87. Given a PCAP containing a recorded version of scenario 36 (SSH
    brute force) - practice reading it without prior context
88. Given a PCAP containing a recorded SQLi attack (scenario 1) -
    identify the payload in Wireshark/tshark
89. DNS tunneling detection in a provided PCAP
90. Identifying a C2 beacon interval from PCAP timing analysis

## Mobile (Android)

91. Setting up an Android emulator + Burp Suite proxy for traffic inspection
92. Static analysis of InsecureBankv2 (OWASP's deliberately vulnerable
    Android app) with jadx
93. Insecure data storage finding - InsecureBankv2 shared preferences
94. Broken cryptography finding - InsecureBankv2 hardcoded key

## Phishing & social engineering (defensive/detection side only)

95. Standing up Gophish against your own lab mail server to see what a
    phishing campaign looks like from the blue-team/detection side -
    never aimed at real recipients
96. Building a Wazuh detection for a suspicious-attachment email pattern
    in a lab mail server's logs

## Container / cloud-adjacent

97. Docker socket exposure → container escape (Vulhub)
98. Misconfigured S3-compatible bucket (MinIO) - public read/write
99. Kubernetes exposed dashboard/API misconfiguration
100. IAM privilege escalation simulation in a local LocalStack (mock
     AWS) environment - no real cloud account touched

## Curated Beginner Additions (Vulhub, Active Response & Sysmon)

101. Jenkins CLI Arbitrary File Read (CVE-2024-23897, Vulhub `jenkins/CVE-2024-23897`)
102. Apache Tomcat HTTP PUT Arbitrary File Upload RCE (CVE-2017-12615, Vulhub `tomcat/CVE-2017-12615`)
103. Redis Lua Sandbox Escape (CVE-2022-0543, Vulhub `redis/CVE-2022-0543`)
104. SSH Brute-Force + Wazuh `firewall-drop` Active Response (auto-ban attacker IP via `iptables` after 5 failures)
105. Windows Endpoint + Microsoft Sysmon + PowerShell LOLBin (`Invoke-WebRequest`) detection in Wazuh

## Web Security Academy & API Labs (PortSwigger / OWASP)

106. CORS misconfiguration (arbitrary origin reflection + `Access-Control-Allow-Credentials: true`) - Juice Shop / Flask
107. WebSockets Cross-Site WebSocket Hijacking (CSWSH) - Juice Shop / lab node app
108. HTTP Host Header password reset poisoning - lab web app
109. HTTP Request Smuggling (CL.TE / TE.CL) - Nginx + Gunicorn lab
110. Server-Side Template Injection (SSTI) in Jinja2 - Vulhub `flask/ssti`
111. Werkzeug debug console PIN / Flask cookie deserialization - Vulhub `flask/cookie-deserialization`
112. NoSQL injection login bypass (`$ne` / `$gt` operator abuse) - Juice Shop / MongoDB lab
113. Business logic flaw (negative quantity / price manipulation) - Juice Shop
114. MFA brute-force / flawed 2FA verification bypass - Juice Shop / DVWA
115. Password reset token predictability / weak reset flow - lab web app
116. OAuth 2.0 redirect_uri validation bypass - local mock IdP lab
117. DOM-based XSS via `location.hash` / `innerHTML` - Juice Shop
118. Web Cache Poisoning via unkeyed `X-Forwarded-Host` header - Nginx + Varnish lab
119. Web Cache Deception (appending `.css` to authenticated profile URL) - Nginx lab
120. Mass Assignment privilege escalation (`role: admin` in JSON body) - Juice Shop
121. API rate-limit bypass via `X-Forwarded-For` header spoofing - Juice Shop / Nginx
122. Prototype Pollution in Node.js JSON merge - lab Express app
123. XML / XPath injection in search filter - bWAPP
124. Open Redirect chaining to phishing/OAuth token leak - bWAPP
125. Subdomain / virtual-host enumeration with `ffuf` against local Nginx vhosts

## Additional Vulhub CVE Reproductions

126. Grafana Arbitrary File Read / Path Traversal (`CVE-2021-43798`) - Vulhub `grafana/CVE-2021-43798`
127. Django `Trunc()` / `Extract()` SQL Injection (`CVE-2022-34265`) - Vulhub `django/CVE-2022-34265`
128. Django 500 Debug Page XSS (`CVE-2017-12794`) - Vulhub `django/CVE-2017-12794`
129. Django GeoDjango GIS SQL Injection (`CVE-2020-9402`) - Vulhub `django/CVE-2020-9402`
130. Nginx + PHP-FPM FastCGI Parsing Vulnerability - Vulhub `nginx/nginx_parsing_vulnerability`
131. Nginx Alias Path Traversal misconfiguration - Vulhub `nginx/insecure-configuration`
132. Sonatype Nexus RCE via EL Injection (`CVE-2019-7238`) - Vulhub `nexus/CVE-2019-7238`
133. Sonatype Nexus EL Injection (`CVE-2020-10199`) - Vulhub `nexus/CVE-2020-10199`
134. Apache Struts2 S2-005 OGNL RCE (`CVE-2010-1870`) - Vulhub `struts2/s2-005`
135. Jenkins Stapler / Groovy RCE (`CVE-2018-1000861`) - Vulhub `jenkins/CVE-2018-1000861`
136. WordPress Plugin RCE (`pwnscriptum`) - Vulhub `wordpress/pwnscriptum`
137. Apache HTTP Server Path Traversal & RCE (`CVE-2021-41773`) - Vulhub `httpd/CVE-2021-41773`
138. Apache HTTP Server Path Traversal (`CVE-2021-42013`) - Vulhub `httpd/CVE-2021-42013`
139. PHP CGI Argument Injection (`CVE-2012-1823`) - Vulhub `php/CVE-2012-1823`
140. PHP-FPM Underflow RCE (`CVE-2019-11043`) - Vulhub `php/CVE-2019-11043`
141. ImageMagick ImageTragick command injection (`CVE-2016-3714`) - Vulhub `imagemagick/CVE-2016-3714`
142. Ghostscript Type Confusion / Sandbox Bypass (`CVE-2018-16509`) - Vulhub
143. Apache ActiveMQ Deserialization / File Write (`CVE-2016-3088`) - Vulhub `activemq/CVE-2016-3088`
144. Apache Shiro RememberMe Padding Oracle / Deserialization (`CVE-2016-4437`) - Vulhub `shiro/CVE-2016-4437`
145. WebLogic XMLDecoder Deserialization RCE (`CVE-2017-10271`) - Vulhub `weblogic/CVE-2017-10271`
146. Kibana Prototype Pollution RCE (`CVE-2019-7609`) - Vulhub `kibana/CVE-2019-7609`
147. SaltStack Auth Bypass & RCE (`CVE-2020-11651`) - Vulhub `saltstack/CVE-2020-11651`
148. F5 BIG-IP / Proxy-style iControl REST auth bypass lab pattern - Vulhub
149. MiniIO / S3-compatible SSRF or misconfigured bucket policy - Vulhub
150. PostgreSQL `COPY ... FROM PROGRAM` RCE via weak DB creds - Vulhub

## SOC Analyst, DFIR & Blue Team Operations

151. Alert triage workflow: pivoting from Wazuh alert to Suricata `eve.json` payload
152. Suricata noise reduction: suppressing benign internal health-check false positives
153. Writing custom Suricata signatures (`local.rules`) for custom lab HTTP user-agents
154. Wazuh FIM tuning: ignoring noisy `/var/cache` & logrotate paths while watching `/etc`
155. Detecting unauthorized `useradd` / `adduser` / `/etc/sudoers` edits in Wazuh
156. Detecting SSH authorized_keys persistence (`~/.ssh/authorized_keys` FIM alert)
157. Detecting systemd service persistence (`/etc/systemd/system/*.service` creation)
158. Detecting reverse-shell spawns from web server (`www-data` -> `/bin/bash`) via `auditd`
159. Detecting base64-encoded bash/curl one-liner execution (`T1059.004`) via `auditd`
160. Detecting `/etc/ld.so.preload` rootkit-style library injection via Wazuh FIM
161. Detecting anomalous outbound DNS queries (high-entropy subdomains) via Suricata + Wazuh
162. Detecting ARP spoofing / MITM attempts on the host-only segment (`arpwatch` + Wazuh)
163. Detecting Nmap SYN/FIN/Xmas port scans in Suricata `eve.json` -> Wazuh correlation
164. Detecting `sqlmap` / `nikto` / `gobuster` User-Agent & 404-spike patterns in Apache/Nginx
165. Linux `journald` / `/var/log/auth.log` deletion or `history -c` tampering detection
166. Automated incident timeline reconstruction from Wazuh Indexer (`alerts.json`) + `tshark`
167. Writing a SOC Incident Report (IoCs, MITRE ATT&CK mapping, containment, remediation)
168. Wazuh SCA (Security Configuration Assessment) CIS benchmark remediation walkthrough
169. Integrating ClamAV `clamdscan` on-demand + Wazuh Active Response for `/tmp` uploads
170. Tuning YARA-X (`yr`) rulesets: benchmarking scan time & eliminating false positives

## Linux & Network Hardening Labs (Purple Team)

171. SSH hardening: disabling password auth, root login, and weak ciphers -> verifying via SCA
172. `ufw` / `nftables` host firewall baseline: restricting lab ports & logging dropped packets
173. `fail2ban` vs Wazuh Active Response (`firewall-drop`) comparison lab
174. Securing Apache/Nginx headers (CSP, X-Frame-Options, HSTS) against DVWA/Juice Shop
175. `auditd` rule engineering: monitoring `execve`, `ptrace`, and `/etc/passwd` writes
176. AppArmor profile enforcement on a custom web service to block `/etc/shadow` reads
177. Linux capability abuse (`CAP_SETUID` on `python3`) vs least-privilege remediation
178. Cron job permission hardening (`/etc/cron.d`, `/var/spool/cron`) + FIM verification
179. NFS `no_root_squash` misconfiguration exploitation -> remediation to `root_squash`
180. PostgreSQL / MySQL network binding (`127.0.0.1` vs `0.0.0.0`) & TLS enforcement

## Container, Kubernetes & Cloud-Adjacent Security

181. Privileged Docker container (`--privileged`) host filesystem mount escape
182. Docker `CAP_SYS_ADMIN` cgroup `release_agent` container escape (isolated lab VM)
183. Malicious/vulnerable Dockerfile audit with `trivy` (`trivy image`) + SBOM generation
184. Secret scanning in git history with `gitleaks` on a deliberately seeded lab repo
185. Unauthenticated `kubelet` read-only port (`10255`) enumeration in `k3s` lab VM
186. Over-privileged Kubernetes ServiceAccount (`cluster-admin` binding) abuse in `k3s`
187. Pod Security Standards (`restricted` vs `privileged`) enforcement in local `k3s`
188. Falco / Wazuh container runtime anomaly detection (shell spawned inside pod)
189. LocalStack mock AWS IAM policy misconfiguration (`iam:PassRole` + `lambda:CreateFunction`)
190. LocalStack mock S3 bucket public-access & CloudTrail-style log analysis in Wazuh

## Forensics, Memory & Binary Basics (Safe Lab Artifacts)

191. Linux live-response triage: collecting `ps`, `ss`, `lsof`, `/proc/<pid>/exe` from a compromised lab VM
192. Extracting an uploaded PHP webshell & attacker IP from a recorded HTTP PCAP
193. Reassembling an exfiltrated file from HTTP/FTP streams in Wireshark (`Follow TCP Stream`)
194. Detecting ICMP tunneling (ping data exfiltration) in a lab PCAP + Suricata
195. Memory dump acquisition (`LiME` / `avml`) on an isolated Ubuntu lab VM
196. Analyzing a lab Linux memory dump with Volatility 3 (`linux.pslist`, `linux.bash`)
197. ELF binary static triage (`file`, `strings`, `readelf`, `objdump`) on a benign lab binary
198. Writing a YARA-X rule from extracted `strings` and hex byte patterns of a toy binary
199. Identifying packed/UPX-compressed benign binaries (`upx -d` + entropy check)
200. End-to-end Purple Team Capstone: chain Scenario 01/02/08/10 -> detect all 4 stages in Wazuh -> write full RCA

---

To claim one: open an issue titled `scenario: NN - name`, reference this
list, mark it `unverified` per `TESTING.md`, and follow the folder
template in `CONTRIBUTING.md`.
