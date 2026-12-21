# Malware Analysis Sandbox Architecture

## Overview

The Koach Malware Analysis Lab is a dedicated Windows-based virtual environment designed to support controlled endpoint behavioral analysis, security telemetry collection and repeatable investigations.

## Architecture Diagram

```mermaid
flowchart TD
    A["Lenovo Legion - Windows 11 Host"]
    B["VMware Workstation Pro 26H2"]
    C["Windows 11 Pro Analysis VM"]
    D["Read-Only ISO Media"]
    E["Endpoint Monitoring Tools"]
    F["Local Evidence Repository"]
    G["Snapshot Recovery"]
    H["SHA-256 Evidence Manifest"]

    A --> B
    B --> C
    D --> C
    C --> E
    E --> F
    F --> H
    B --> G

    E --> I["Process Monitor"]
    E --> J["Process Explorer"]
    E --> K["Autoruns"]
    E --> L["Sysmon"]
```

## Host Infrastructure

| Component | Specification |
|---|---|
| System | Lenovo Legion |
| Processor | Intel Core i7-14700HX |
| Memory | 32 GB |
| GPU | NVIDIA RTX 4060 Laptop GPU |
| Operating System | Windows 11 Home 26H2 |
| OS Build | 26300.10253 |
| Hypervisor | VMware Workstation Pro 26H2 |
| Hypervisor Version | 26.5.0 |
| Hypervisor Build | 25993741 |

## Guest Infrastructure

| Component | Specification |
|---|---|
| Virtual Machine | CTA 6 Test VM |
| Operating System | Windows 11 Pro 26H2 |
| OS Build | 26300.10253 |
| Memory | 8 GB |
| Virtual CPU | 6 cores |
| Virtual Disk | 450 GB |
| Disk Allocation | Dynamically allocated |
| Storage Controller | NVMe |
| Firmware | UEFI |
| Virtual TPM | Present |
| Virtual Network Adapter | Removed |

## Isolation Controls

| Control | Configuration |
|---|---|
| Network Connectivity | Disabled through adapter removal |
| Shared Folders | Disabled |
| Clipboard Sharing | Disabled |
| Drag and Drop | Disabled |
| USB Passthrough | Removed |
| VNC Connections | Disabled |
| 3D Acceleration | Previously disabled; final verification pending |
| Microsoft Defender | Final verification pending |
| Virtual Media | Read-only ISO; final disconnection verification pending |

Temporary network and clipboard access were permitted during trusted software preparation. Both integrations were subsequently disabled.

## Trusted Software Transfer

Analysis utilities were transferred using read-only virtual ISO media.

The transfer process included:

1. Acquisition from official vendor sources.
2. Digital signature verification.
3. ISO creation using Microsoft Oscdimg.
4. Virtual DVD mounting.
5. Local file transfer.
6. SHA-256 source and destination comparison.

### Verification Results

- 153 executable signatures validated.
- 166 files transferred.
- 166 matching SHA-256 hashes.
- Zero observed hash mismatches.

## Monitoring Architecture

| Monitoring Tool | Primary Function |
|---|---|
| Process Monitor | Filesystem, registry and process activity |
| Process Explorer | Process hierarchy and execution context |
| Autoruns | Startup and persistence visibility |
| Sysmon | Continuous endpoint security telemetry |

Sysmon uses a custom XML configuration designed to provide expanded behavioral visibility.

## Evidence Storage

```text
C:\Evidence\
├── Autoruns\
│   └── autoruns-clean-baseline.arn
├── Baseline\
│   ├── process-explorer-baseline.txt
│   └── procmon-clean-baseline.PML
├── Procmon\
├── Sysmon\
│   ├── sysmon-active-config.txt
│   ├── sysmon-clean-baseline.evtx
│   └── sysmon-lab-config.xml
└── evidence-sha256.csv
```

Evidence integrity is documented through a SHA-256 manifest containing six baseline artifact hashes.

## Snapshot Strategy

| Snapshot | Purpose |
|---|---|
| 01 - Clean Windows 11 Baseline | Original operating system recovery point |
| 02 - Analysis-Ready Baseline | Patched and instrumented analysis environment |

Snapshots support repeatable investigations and guest recovery.

They do not replace independent backups or guarantee protection against hypervisor vulnerabilities.

## Security Limitations

- Virtualization does not guarantee complete malware containment.
- Offline analysis limits visibility into network-dependent behavior.
- Monitoring tools may not capture every malicious operation.
- Broad telemetry collection may generate substantial event volume.
- Evidence collected inside a potentially compromised guest may be subject to modification.
- Final security verification is required before introducing suspicious samples.

## Current Status

The sandbox has been deployed, patched and instrumented. Baseline evidence and recovery snapshots have been created.

No suspicious samples have been executed within the local sandbox.
