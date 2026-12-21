# Phase 4 — Lessons Learned

## Overview

The deployment of the local malware-analysis sandbox presented several technical and security challenges. Each challenge provided an opportunity to evaluate existing assumptions, troubleshoot infrastructure limitations and implement corrective actions.

## 1. Infrastructure Capacity Planning

**Challenge:** The original Proxmox environment had insufficient available storage for the proposed investigation.

**Resolution:** Migrated the analysis environment to VMware Workstation on a Lenovo Legion with sufficient available storage.

**Lesson:** Evaluate physical storage, virtual disk requirements and snapshot growth before deploying an analysis environment.

## 2. Virtual Machine Resource Allocation

**Challenge:** VMware failed to allocate the initially requested 12 GB of memory.

**Resolution:** Reduced the guest memory allocation to 8 GB, allowing the virtual machine to start successfully.

**Lesson:** Resource allocation must account for both host and guest operating system requirements.

## 3. Hypervisor Security

**Challenge:** VMware Workstation Pro 17.5.2 was identified as outdated during the pre-execution security assessment.

**Resolution:** Acquired, verified and installed VMware Workstation Pro 26H2 directly from Broadcom.

**Lesson:** A virtual machine should not automatically be considered a secure environment. Hypervisor patching is an essential component of sandbox preparation.

## 4. Software Supply Chain Security

**Challenge:** Analysis utilities and remediation packages required validation before deployment.

**Resolution:** Used vendor-published checksums, Authenticode signatures and SHA-256 file comparisons.

**Results:**

- 153 valid Sysinternals executable signatures.
- 166 matching source and destination file hashes.
- VMware installer checksum and digital signature successfully verified.

**Lesson:** File integrity, publisher authenticity and behavioral safety are separate security considerations.

## 5. Offline Windows Patching

**Challenge:** Offline update preparation revealed an unmet servicing stack prerequisite.

**Resolution:** Temporarily enabled NAT connectivity before introducing suspicious samples. Windows Update successfully resolved the dependencies and installed the required updates.

**Lesson:** Security procedures should remain adaptable when the original approach becomes inefficient, provided the associated risks are understood and documented.

## 6. Host-to-Guest Integration

**Challenge:** Disabled clipboard sharing prevented efficient transfer of configuration commands.

**Resolution:** Temporarily enabled clipboard integration and installed VMware Tools during trusted lab preparation.

Clipboard sharing was subsequently disabled.

**Lesson:** Temporary exceptions to isolation controls must be documented, limited in scope and reversed before introducing untrusted software.

## 7. Behavioral Baseline Importance

**Challenge:** Process access activity can appear suspicious without sufficient context.

**Observation:** Of the 1,000 most recent Sysmon events reviewed before sample execution, 867 represented process access activity.

**Lesson:** Cross-process access is not inherently malicious. Behavioral context, process relationships and corroborating evidence are necessary before reaching a security conclusion.

## 8. Telemetry Volume Management

**Challenge:** Broad Sysmon monitoring generated substantial event volume.

**Resolution:** Retained the broad configuration for laboratory visibility while documenting its limitations.

**Lesson:** Monitoring configurations should be designed around investigation objectives. Laboratory configurations may be unsuitable for production environments.

## 9. Evidence Integrity and Automation

**Challenge:** The initial PowerShell hash manifest command attempted to hash its own output file while the file was being written.

**Resolution:** Excluded the output manifest from file enumeration and successfully generated six SHA-256 entries.

**Lesson:** Evidence collection scripts require validation. Output files should be excluded from their own input enumeration.

## 10. Evidence Handling and Privacy

**Challenge:** Technical screenshots contained potentially identifying system information.

**Resolution:** Prepared sanitized copies for public documentation while retaining original evidence locally.

**Lesson:** Public portfolio documentation must balance technical transparency with privacy and operational security.

## 11. Recovery and Containment

Two virtual machine snapshots were created:

- 01 - Clean Windows 11 Baseline
- 02 - Analysis-Ready Baseline

**Lesson:** Snapshots support repeatability and guest recovery but do not guarantee malware containment or replace independent backups.

## Professional Development

This phase strengthened practical experience in:

- Vulnerability management
- Endpoint security engineering
- Infrastructure troubleshooting
- Software integrity verification
- PowerShell automation
- Security telemetry configuration
- Evidence preservation
- Technical documentation
- Risk-based decision-making

These competencies are directly applicable to SOC investigations, detection engineering and cyber defense engineering.

## Final Reflection

The most important outcome of this phase was establishing a documented, patched and instrumented investigation environment rather than immediately executing an untrusted application.

Security decisions were based on available evidence, identified risks and technical limitations.

The suspicious installer remains unexecuted within the local sandbox. No final determination of its maliciousness or safety has been made.
