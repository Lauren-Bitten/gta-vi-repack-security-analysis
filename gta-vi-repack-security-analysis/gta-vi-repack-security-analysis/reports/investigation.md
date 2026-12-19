# Investigation report

**Date:** December 18, 2026  
**Sample:** `setup.exe` (approximately 7 MB)  
**Scope:** Unofficial GTA VI-labelled PC repack, approximately 147 GB of compressed data  
**Disposition:** Suspicious — inconclusive

## Objective
I wanted to evaluate an unfamiliar installer before running it. I examined file reputation, reported sandbox behavior, related files, digital signatures and hashes. I did not independently establish that the package contained the advertised game.

## Findings

### 1. Antivirus and reputation
Windows Security reported zero threats after a custom scan of 59 files lasting one second. That short scan does not establish that all compressed contents were inspected. VirusTotal reported 6/69 detections, including generic Trojan and riskware classifications, and a community score of +8. Community opinion is not proof of safety.

### 2. Behavior
I reviewed third-party sandbox reports, not a locally executed sandbox experiment. Temporary files, decompression components, uninstall entries and application compatibility settings were consistent with ordinary installation. The reports also showed commands involving `host.cmd` and `hosts.exe` to map multiple domains to `109.94.209.70`. The comments described those domains as fake repack websites; I did not independently validate that explanation or ownership of the IP.

VirusTotal displayed tags for obfuscation, persistence, debugger detection and self-deletion, as well as ATT&CK mappings for process injection and token manipulation. These are reported classifications, not confirmation that each technique succeeded. Browser-related paths were opened, but credential theft was not demonstrated. Registry writes shown in the report largely concerned installation, Explorer and compatibility settings; malicious autostart was not confirmed.

### 3. Network
The Relations report listed one contacted domain and ten contacted IP addresses. Visible entries had zero vendor detections, including `assets.msn.com`, `162.159.36.2` and addresses in `23.195.81.*`. Memory-pattern domains are not proof of network contact. The hosts-file destination was observed in commands, not established as contacted. No clear C2 or exfiltration was established.

### 4. Related files
VirusTotal listed 11 execution parents and 75 dropped files. Two related parent executables had 60/65 and 22/68 detections. A malicious parent may launch or distribute an otherwise unrelated payload; those verdicts do not prove this sample is malicious. The exported report showed only the first ten dropped-file entries, including `facompress.dll` (2/69) and `setup.tmp` (0/69). The remaining files were not individually reviewed.

### 5. Signature and identity
`Get-AuthenticodeSignature` returned `NotSigned`. Publisher identity could not be authenticated through a signature. `Get-FileHash -Algorithm SHA256` produced the same digest as the VirusTotal report, confirming sample identity, not safety.

### 6. Verification script and file integrity
I read the supplied batch file without executing it. It changed directories and launched QuickSFV with an MD5 manifest. I used built-in PowerShell instead because the bundled executable was not independently verified. All six BIN files matched the supplied manifest. The manifest came with the download and was not independently authenticated; MD5 also has known collision weaknesses.

## Disposition
The evidence supports a suspicious but inconclusive classification. I recommend not executing the installer on a primary computer. The package's origin, launcher, runners and compressed contents remain unverified. If further defensive analysis is warranted, use a disposable isolated VM with no personal data, shared drives, clipboard or bridged networking.

## Lessons learned
- Hashing checks consistency or identity; it does not establish trust.
- Digital signatures can support authenticity and integrity when the signer is trusted.
- A clean antivirus result is not a guarantee.
- Related-file detections and sandbox technique labels require context.
- Distinguish observed facts from analyst inference and unconfirmed behavior.
