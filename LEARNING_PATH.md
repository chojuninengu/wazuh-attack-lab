# Learning Path

A suggested order through `docs/scenario-index.md`, loosely mirroring how
TryHackMe/HackTheBox structure their own curricula - beginner fundamentals
first, specialization tracks after. Check items off as you go; nothing
here is mandatory or ordered-strict, it's a sane default if you don't
know where to start.

## Track 1 - Foundations
- [ ] #36 SSH brute-force
- [ ] #1 SQL injection (DVWA)
- [ ] #2 Stored XSS
- [ ] #38 FTP anonymous access + backdoor

## Track 2 - Web Exploitation
- [ ] #3-#20 (full web application category)
- [ ] #21-#35 (known CVE reproduction via Vulhub)

## Track 3 - Network Services
- [ ] #37, #39-#50 (network service exploitation category)

## Track 4 - Privilege Escalation
- [ ] #51-#60 (Linux + Windows privesc)

## Track 5 - Active Directory
*(requires your own Windows Server ISO - see the note in
`docs/scenario-index.md`'s AD section)*
- [ ] #61 Build the lab DC first
- [ ] #62-#68 in order

## Track 6 - Detection Engineering
*(pairs with `defender-stack/` - do these against the hardened machine,
not a bare target)*
- [ ] #71 EICAR + ClamAV/FIM (already built, start here)
- [ ] #69, #70, #73, #75 (Atomic Red Team simulations)
- [ ] #76-#78 (tuning and correlation rule writing)

## Track 7 - Deeper Specializations (pick based on interest)
- Malware analysis: #79-#82
- Buffer overflow / binary exploitation: #83-#86
- PCAP / network forensics: #87-#90
- Mobile (Android): #91-#94
- Phishing (defensive side): #95-#96
- Container/cloud: #97-#100

## A note on pacing

TryHackMe-style platforms space this content across months of guided
rooms. Don't rush - each scenario is more valuable if you also read the
"What Wazuh should show" section closely enough to explain it to someone
else, not just get the shell. If you get stuck, open an issue; if you
clear one cleanly, consider claiming it as a tester per `TESTING.md`.
