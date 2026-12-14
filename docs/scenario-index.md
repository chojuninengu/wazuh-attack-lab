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

---

To claim one: open an issue titled `scenario: NN - name`, reference this
list, mark it `unverified` per `TESTING.md`, and follow the folder
template in `CONTRIBUTING.md`.
