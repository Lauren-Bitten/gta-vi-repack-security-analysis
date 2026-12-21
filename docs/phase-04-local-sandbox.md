# Phase 4 — Local Malware Analysis Sandbox Deployment

## 1. Executive Summary

**Project:** GTA VI Repack Security Analysis  
**Analyst:** Lauren Bitten (Koach)  
**Date:** December 20–21, 2026  
**Phase:** Local Sandbox Deployment and Security Hardening  
**Status:** Sandbox deployed; final security verification pending

Following the initial static analysis and cloud-based behavioral analysis of an untrusted software installer, a dedicated Windows malware-analysis environment was developed to support future controlled behavioral investigations.

The objective of this phase was to establish a patched, isolated, instrumented and recoverable virtual environment before introducing any suspicious samples.

No suspicious samples were executed during this phase.

## 2. Project Objectives

- Deploy a dedicated malware-analysis virtual machine.
- Minimize interaction between the guest and host operating systems.
- Identify and remediate outdated software components.
- Validate the integrity and authenticity of analysis utilities.
- Configure endpoint security monitoring.
- Establish pre-execution behavioral baselines.
- Preserve collected evidence using SHA-256 hashes.
- Create recoverable virtual machine snapshots.

## 3. Infrastructure Assessment

The initial deployment strategy involved cloning an existing Windows virtual machine within a Proxmox home lab.

### Initial Proxmox Configuration

| Component | Configuration |
|---|---|
| VM ID | 105 |
| VM Name | malware-analysis-01 |
| Memory | 8 GB |
| CPU | 4 virtual cores |
| Virtual Disk | 80 GB |
| Network | Disconnected |
| Physical Storage | 512 GB NVMe |

Available Proxmox storage was insufficient for the proposed full-package analysis.

Additional investigation revealed that the configured external backup storage was not physically connected. The storage directory was therefore reporting capacity associated with the internal filesystem.

To avoid impacting existing virtual machines or repurposing external storage, the deployment strategy was changed to a local VMware Workstation environment.

## 4. Local Sandbox Deployment

### Host System

| Component | Configuration |
|---|---|
| Platform | Lenovo Legion |
| Processor | Intel Core i7-14700HX |
| Memory | 32 GB |
| Graphics | NVIDIA RTX 4060 Laptop GPU |
| Host OS | Windows 11 Home 26H2 |
| Verified OS Build | 26300.10253 |
| Hypervisor | VMware Workstation Pro 26H2 |
| Hypervisor Version | 26.5.0 |
| Hypervisor Build | 25993741 |

### Guest System

| Component | Configuration |
|---|---|
| VM Name | CTA 6 Test VM |
| Operating System | Windows 11 Pro 26H2 |
| Verified OS Build | 26300.10253 |
| Memory | 8 GB |
| CPU | 6 virtual cores |
| Virtual Disk | 450 GB, dynamically allocated |
| Disk Controller | NVMe |
| Firmware | UEFI |
| Virtual TPM | Present |

The initial memory allocation of 12 GB caused a VMware memory allocation failure. Reducing the allocation to 8 GB resolved the immediate startup blocker.

The virtual machine was successfully deployed using trusted Windows installation media.

## 5. Isolation and Security Controls

| Security Control | Status |
|---|---|
| Virtual Network Adapter | Removed |
| USB Controller | Removed |
| Shared Folders | Disabled |
| Clipboard Sharing | Disabled |
| Drag and Drop | Disabled |
| VNC Connections | Disabled |
| 3D Acceleration | Previously disabled; final recheck pending |
| Microsoft Defender | Final protection status verification pending |

Temporary NAT networking and clipboard integration were permitted during trusted software preparation and operating system patching.

These integrations were subsequently disabled before the analysis-ready snapshot was created.

Virtualization reduces exposure but does not guarantee complete containment of malicious software.

## 6. Vulnerability Assessment and Remediation

### Hypervisor Remediation

The installed VMware Workstation Pro version was identified as outdated during the pre-execution security assessment.

| Component | Before | After |
|---|---|---|
| VMware Version | 17.5.2 | 26.5.0 |
| Build | 23775571 | 25993741 |

The updated installer was acquired directly from Broadcom's official support portal.

Verification included:

- SHA-256 comparison against the vendor-published checksum.
- Authenticode digital signature validation.
- Publisher identity verification.

**Installer SHA-256:**

`4ea3df5b039b0532ad1697c9deca5bb654ab1bde667f521f5ba9b86d62cd66fe`

**Publisher:** Broadcom Inc.

**Signature Status:** Valid

The upgrade was completed successfully. Existing virtual machine inventory, the original snapshot and guest functionality were preserved.

### Guest Operating System Remediation

The initial Windows installation required subsequent security updates.

| Component | Initial | Final |
|---|---|---|
| Windows Build | 26300.9457 | 26300.10253 |
| Servicing Stack | 26100.9441.1.11 | 26100.10248.1.15 |
| Target Update | Not Installed | KB5143899 Verified |

An offline update delivery method was initially prepared using Microsoft Update Catalog packages and read-only ISO media.

An unmet servicing stack prerequisite complicated offline installation. Temporary NAT connectivity was subsequently used to allow Windows Update to resolve the dependencies.

Successful remediation was verified using:

- winver
- DISM package enumeration
- Get-HotFix

The temporary virtual network adapter was removed following patch installation.

## 7. Software Supply Chain Verification

Microsoft Sysinternals Suite was acquired from Microsoft's official distribution page.

PowerShell Authenticode verification returned valid signatures for all 153 examined executables.

Microsoft Oscdimg was used to create read-only virtual media for transferring the analysis utilities into the isolated virtual machine.

| Verification Metric | Result |
|---|---|
| Total Items Transferred | 166 |
| Executables Examined | 153 |
| Valid Executable Signatures | 153 |
| SHA-256 File Comparisons | 166 |
| Matching File Hashes | 166 |
| Hash Mismatches | 0 |

The successful hash comparisons verified that the transferred files matched the contents of the source media.

Digital signatures and matching hashes establish specific authenticity and integrity properties but do not independently guarantee software safety.

## 8. Endpoint Monitoring Configuration

The following utilities were configured to support endpoint behavioral investigations.

| Tool | Purpose |
|---|---|
| Process Monitor | Filesystem, registry and process activity |
| Process Explorer | Running processes and parent-child relationships |
| Autoruns | Startup entries and persistence visibility |
| Sysmon | Windows security telemetry |

### Process Monitor

- Initial clean-system activity captured.
- Default display filters reviewed.
- Filtered event retention enabled.
- Native PML evidence file saved.

### Process Explorer

Investigation columns were configured to provide additional visibility into:

- Process identifiers.
- Parent process identifiers.
- User context.
- Executable paths.
- Command-line arguments.
- Autostart locations.
- Process integrity levels.

A pre-execution process baseline was saved.

### Autoruns

A persistence baseline was collected with Microsoft and Windows entry hiding disabled.

The baseline was saved using the native ARN file format.

### Sysmon

| Component | Configuration |
|---|---|
| Version | 15.31 |
| Service | Sysmon64 |
| Driver | SysmonDrv |
| Configuration Schema | 4.90 |
| Hash Algorithms | SHA256, IMPHASH |

A custom monitoring configuration was successfully validated and applied.

The configuration includes process creation, process termination, process access, network connections, driver loading, remote thread creation, file creation, registry activity, DNS queries, process tampering and file deletion detection.

## 9. Telemetry Validation

A sample of the most recent 1,000 Sysmon events was reviewed following deployment of the custom configuration.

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

Process access represented 86.7% of the observed events.

This demonstrated that substantial cross-process activity can occur during normal Windows operation. Process access events alone are insufficient to establish malicious process injection.

All observed events were generated before introducing the suspicious installer.

## 10. Baseline Evidence Collection

Six evidence artifacts were collected.

| Evidence File | Size in Bytes |
|---|---:|
| autoruns-clean-baseline.arn | 7790980 |
| process-explorer-baseline.txt | 36119 |
| procmon-clean-baseline.PML | 64222036 |
| sysmon-active-config.txt | 3042 |
| sysmon-clean-baseline.evtx | 49352704 |
| sysmon-lab-config.xml | 579 |

A SHA-256 manifest was generated using PowerShell.

The initial manifest generation encountered a self-reference issue because the output CSV was included in the file enumeration.

The command was corrected to exclude the manifest itself. Six manifest entries were subsequently confirmed without errors.

Raw evidence is retained locally. Only sanitized and reviewed artifacts should be published publicly.

## 11. Snapshot and Recovery Strategy

Two virtual machine snapshots were successfully created.

| Snapshot | Purpose |
|---|---|
| 01 - Clean Windows 11 Baseline | Original operating system recovery point |
| 02 - Analysis-Ready Baseline | Patched and instrumented environment with collected baseline evidence |

Both snapshots were confirmed in VMware Workstation.

Snapshots provide a guest recovery mechanism but are not a substitute for host backups or security isolation.

## 12. Skills Demonstrated

- Malware analysis environment engineering.
- Vulnerability assessment and remediation.
- Virtualization and infrastructure troubleshooting.
- Windows endpoint security hardening.
- Software supply chain verification.
- PowerShell automation.
- Sysmon telemetry configuration.
- Evidence collection and integrity preservation.
- Technical investigation documentation.

## 13. Limitations

- Virtualization cannot guarantee complete malware containment.
- Offline analysis cannot fully reproduce network-dependent behavior.
- Broad Sysmon monitoring can generate substantial event volume.
- Process access telemetry does not directly prove cross-process memory writes.
- Not every configured Sysmon event type has been independently exercised.
- Final Defender protection, display acceleration and virtual media disconnection checks remain outstanding.
- No local dynamic analysis of the suspicious installer has been conducted.

## 14. Phase 4 Disposition

The local malware-analysis environment was successfully deployed, patched and instrumented.

Pre-execution behavioral evidence was collected and a recovery snapshot was established.

The original suspicious installer remains unexecuted within the local sandbox. Its final security disposition remains unresolved.

Future controlled analysis requires completion of outstanding security checks and a separate documented risk assessment.
