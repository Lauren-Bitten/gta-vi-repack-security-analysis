# Unofficial Game Installer — Security Investigation

**Case:** GTA VI-labelled PC repack | **Date:** 2026-12-18 | **Disposition:** Suspicious — inconclusive

## Overview
I investigated an unofficial game installer before executing it on my personal computer. The goal was to determine whether its files were intact, identify suspicious behavior, and evaluate whether the evidence justified trusting the software. The claimed game identity and publisher were not independently authenticated.

## Key findings
- Microsoft Defender: 59 files scanned, zero threats reported; scan lasted one second.
- VirusTotal: 6/69 detections; community score +8 at the time of review.
- Installer SHA-256 matched the VirusTotal sample exactly.
- All six BIN files matched their supplied MD5 manifest.
- Installer was unsigned; sandbox reports showed hosts-file modification commands.
- Two related execution parents were flagged by 60/65 and 22/68 vendors; this does not transfer their verdicts to the investigated sample.
- No clear evidence of command-and-control or credential theft was established in the reviewed material.

## Repository contents
| Path | Purpose |
|---|---|
| [reports/investigation.md](reports/investigation.md) | Full plain-English case report |
| [evidence/indicators.csv](evidence/indicators.csv) | Hashes and network observations |
| [evidence/hash-verification.csv](evidence/hash-verification.csv) | Expected and observed file hashes |
| [evidence/README.md](evidence/README.md) | Evidence provenance and limitations |
| [scripts/verify-integrity.ps1](scripts/verify-integrity.ps1) | Read-only PowerShell verification helper |

## Skills demonstrated
Endpoint triage, reputation analysis, sandbox report interpretation, PowerShell, cryptographic hashing, signature verification, indicator correlation, and risk-based disposition.

## Reproduce the verification
From PowerShell, run the reviewed script against an existing sample directory:

```powershell
.\scripts\verify-integrity.ps1 -SamplePath 'D:\Samples\Case01'
```

The script reads files and calculates hashes. It does not launch the installer or bundled utilities, change execution policy, or modify security settings. Large files can take time to hash.

## Conclusion
File integrity passed, but trust was not established. Execution on a primary computer is not recommended. Any further dynamic testing should be conducted in an isolated, disposable analysis environment without personal data or shared folders.

**Key takeaway: Integrity does not equal trust.**

This repository is for defensive security education. It contains no game payloads, executables, download instructions, or personal filesystem paths.
