# GTA VI Repack — Defensive Security Analysis

![Focus](https://img.shields.io/badge/Focus-Defensive_Cybersecurity-blue)
![Analysis](https://img.shields.io/badge/Analysis-Malware_Investigation-orange)
![Lab](https://img.shields.io/badge/Lab-VMware_Workstation-blue)
![Monitoring](https://img.shields.io/badge/Monitoring-Sysmon-purple)
![Status](https://img.shields.io/badge/Status-Investigation_Ongoing-yellow)

## Project Overview

A defensive cybersecurity investigation of an untrusted, unofficial game installer using threat intelligence, cryptographic hashing, static analysis, third-party sandbox reports, endpoint telemetry and security infrastructure engineering.

This project evolved from an initial software integrity assessment into the development of a dedicated malware-analysis laboratory designed to support repeatable endpoint behavioral investigations.

The investigation emphasizes evidence-based decision-making, software supply chain security, vulnerability remediation, security monitoring and forensic evidence preservation.

**Analyst:** Lauren Bitten (Koach)

## Investigation Progress

| Phase | Description | Status |
|---|---|---|
| Phase 1 | Initial file triage and integrity verification | Completed |
| Phase 2 | Static analysis and detection engineering | Initial assessment completed |
| Phase 3 | Third-party sandbox behavioral analysis | Initial assessment completed |
| Phase 4 | Local sandbox deployment and security hardening | Documented; final checks pending |
| Phase 5 | Controlled local behavioral analysis | Pending risk assessment |

## Investigation Methodology

```mermaid
flowchart TD
    A[Untrusted Software] --> B[File Triage]
    B --> C[Cryptographic Hashing]
    C --> D[Static Analysis]
    D --> E[Threat Intelligence]
    E --> F[Third-Party Sandbox Reports]
    F --> G[Behavioral Assessment]
    G --> H[Local Sandbox Engineering]
    H --> I[Security Hardening]
    I --> J[Endpoint Monitoring]
    J --> K[Baseline Evidence Collection]
    K --> L[Pre-Execution Risk Assessment]
    L --> M[Final Disposition Pending]
```

## Tools and Technologies

| Category | Tools |
|---|---|
| Threat Intelligence | VirusTotal, Hybrid Analysis |
| Endpoint Security | Microsoft Defender |
| Process Analysis | Process Monitor, Process Explorer |
| Persistence Analysis | Autoruns |
| Security Telemetry | Sysmon |
| Automation | PowerShell |
| Cryptographic Verification | SHA-256, MD5, Authenticode |
| Virtualization | VMware Workstation Pro, Proxmox |
| Windows Deployment | Windows ADK, Oscdimg |
| Evidence Preservation | PML, EVTX, ARN, CSV, XML |
| Documentation | GitHub, Markdown, Mermaid |

## Key Investigation Findings

The initial investigation identified several behaviors requiring additional security review:

- Unsigned installer executable.
- Conflicting antivirus detection results.
- Suspicious behaviors reported by third-party sandbox analysis.
- Hosts file modification.
- Cross-process memory activity requiring additional context.
- Extracted suspicious domain indicators without confirmed communication to those domains.

These findings warrant investigation but do not independently establish that the installer is malicious.

The original installer has not been executed locally.

## Koach Malware Analysis Lab

A dedicated Windows-based analysis environment was deployed to support future controlled endpoint investigations.

### Lab Specifications

| Component | Configuration |
|---|---|
| Host Platform | Lenovo Legion |
| Processor | Intel Core i7-14700HX |
| Host Memory | 32 GB |
| Hypervisor | VMware Workstation Pro 26H2 |
| Hypervisor Build | 25993741 |
| Guest OS | Windows 11 Pro 26H2 |
| Guest OS Build | 26300.10253 |
| Guest Memory | 8 GB |
| Virtual CPU | 6 cores |
| Virtual Storage | 450 GB |
| Network Adapter | Removed |
| Shared Folders | Disabled |
| Clipboard Integration | Disabled |
| USB Passthrough | Removed |
| Recovery Snapshots | 2 |

### Sandbox Architecture

```mermaid
flowchart TD
    A[Lenovo Legion Host] --> B[VMware Workstation Pro]
    B --> C[Isolated Windows 11 VM]
    D[Read-Only ISO Media] --> C
    C --> E[Process Monitor]
    C --> F[Process Explorer]
    C --> G[Autoruns]
    C --> H[Sysmon]
    E --> I[Baseline Evidence]
    F --> I
    G --> I
    H --> I
    I --> J[SHA-256 Evidence Manifest]
    B --> K[Recovery Snapshots]
```

## Phase 4 — Security Engineering Results

| Security Metric | Result |
|---|---|
| VMware Upgrade | 17.5.2 to 26.5.0 |
| Guest Windows Update | KB5143899 verified |
| Sysinternals Executable Signatures | 153 of 153 valid |
| Tool Transfer SHA-256 Verification | 166 of 166 matched |
| Tool Transfer Hash Mismatches | 0 |
| Monitoring Utilities Configured | 4 |
| Baseline Evidence Artifacts | 6 |
| Evidence Manifest Entries | 6 |
| Recovery Snapshots | 2 |
| Local Suspicious Sample Executions | 0 |

### Hypervisor Security Remediation

The installed hypervisor was identified as outdated during the pre-execution assessment.

A replacement installer was obtained directly from Broadcom, validated against its published SHA-256 checksum and verified using Authenticode before installation.

![VMware Installer Verification](evidence/phase-04/vmware-installer-verification.png)

### Endpoint Telemetry Configuration

A custom Sysmon configuration was deployed to expand visibility into process activity, registry modifications, filesystem events, DNS queries and process tampering.

The configuration was successfully validated using Sysmon schema version 4.90.

[View the custom Sysmon configuration](configurations/sysmon-lab-config.xml)

### Baseline Telemetry Validation

The most recent 1,000 Sysmon events were reviewed following the configuration update.

| Event ID | Description | Count |
|---|---|---:|
| 5 | Process Termination | 1 |
| 10 | Process Access | 867 |
| 11 | File Creation | 18 |
| 12 | Registry Object Create/Delete | 92 |
| 13 | Registry Value Set | 8 |
| 22 | DNS Query | 1 |
| 26 | File Deletion Detected | 13 |
| | Total | 1000 |

Process access represented 86.7% of the reviewed events.

This observation demonstrates the importance of behavioral context when investigating cross-process activity. Process access alone is not sufficient evidence of malicious process injection.

![Sysmon Telemetry Validation](evidence/phase-04/sysmon-telemetry-validation.png)

### Evidence Preservation

Six pre-execution evidence artifacts were collected using Process Monitor, Process Explorer, Autoruns and Sysmon.

A SHA-256 manifest was generated to document artifact integrity.

Original forensic artifacts are retained locally. Selected sanitized screenshots are included in this repository.

![Evidence Inventory](evidence/phase-04/baseline-evidence-inventory.png)

### Snapshot Recovery

Two recovery snapshots were created:

- **01 - Clean Windows 11 Baseline**
- **02 - Analysis-Ready Baseline**

![Snapshot Verification](evidence/phase-04/snapshot-verification.png)

Snapshots provide repeatable guest recovery points but do not guarantee complete containment or replace independent backups.

## Technical Documentation

| Document | Description |
|---|---|
| [Phase 4 Technical Report](docs/phase-04-local-sandbox.md) | Sandbox deployment, remediation and validation |
| [Sandbox Architecture](docs/sandbox-architecture.md) | Infrastructure and security controls |
| [Lessons Learned](docs/lessons-learned.md) | Technical challenges and corrective actions |
| [Supporting Evidence](evidence/phase-04/README.md) | Evidence index and handling policy |
| [Sysmon Configuration](configurations/sysmon-lab-config.xml) | Custom endpoint monitoring rules |
| [Detection Engineering](detections/) | Detection-related investigation artifacts |
| [Lab Resources](lab/) | Supporting laboratory resources |

## Skills Demonstrated

- Malware analysis and behavioral investigation
- Threat intelligence analysis
- Detection engineering
- Endpoint security monitoring
- Vulnerability assessment and remediation
- Software supply chain verification
- Windows security engineering
- Virtualization and sandbox deployment
- PowerShell automation
- Cryptographic hashing
- Digital evidence preservation
- Technical documentation
- Risk-based security decision-making

## Security Limitations

- Virtualization does not guarantee complete malware containment.
- Third-party sandbox findings require contextual interpretation.
- Offline analysis limits visibility into network-dependent behavior.
- Matching file hashes do not establish behavioral safety.
- Valid digital signatures do not guarantee software is harmless.
- Process access events do not directly establish process injection.
- Broad Sysmon monitoring can generate substantial event volume.
- Final Defender, display acceleration and virtual media verification remain outstanding.
- No local dynamic analysis of the suspicious installer has been performed.

## Current Investigation Status

The local malware-analysis sandbox has been deployed, patched and instrumented.

Baseline endpoint telemetry has been collected, evidence integrity has been documented and recovery snapshots have been created.

The investigation remains open pending final security verification and a separate risk assessment.

**Final malware disposition: Undetermined.**

## Disclaimer

This repository is intended strictly for educational and defensive cybersecurity research. It documents the security analysis of an untrusted software installer and does not distribute game files, executable samples, cracks, or copyrighted software.

All local analysis was performed without executing the investigated installer. Behavioral findings were obtained from third-party sandbox reports. The findings do not constitute a guarantee of software safety.

This project is independently maintained and is not affiliated with Rockstar Games, Take-Two Interactive or any unofficial software distributor.
