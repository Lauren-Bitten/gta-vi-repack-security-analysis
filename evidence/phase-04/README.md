# Phase 4 — Supporting Evidence

## Overview

This directory contains 14 sanitized supporting screenshots from the deployment, security hardening and validation of the local malware-analysis sandbox.

**Collection Date:** December 20–21, 2026

## Evidence Index

| ID | Evidence Description | Artifact | Status |
|---|---|---|---|
| E04-01 | VMware installer integrity and authenticity | [Screenshot](vmware-installer-verification.png) | Published |
| E04-02 | VMware Workstation upgrade confirmation | [Screenshot](vmware-upgrade-verified.png) | Published |
| E04-03 | Sysinternals digital signature verification | 153 valid signatures reported | Text-reported result |
| E04-04 | Sysinternals transfer integrity | [Screenshot](sysinternals-hash-verification.png) | Published |
| E04-05 | Guest Windows patch verification | [Screenshot](guest-patch-verification.png) | Published |
| E04-06 | Process Monitor baseline configuration | [Screenshot](procmon-baseline.png) | Published |
| E04-07 | Process Explorer configuration | [Screenshot](process-explorer-baseline.png) | Published |
| E04-08 | Autoruns persistence baseline | [Screenshot](autoruns-baseline.png) | Published |
| E04-09 | Sysmon custom configuration validation | [Screenshot](sysmon-config-validation.png) | Published |
| E04-10 | Expanded Sysmon telemetry | [Screenshot](sysmon-telemetry-validation.png) | Published |
| E04-11 | Baseline evidence inventory | [Screenshot](baseline-evidence-inventory.png) | Published |
| E04-12 | SHA-256 evidence manifest | [Screenshot](evidence-manifest-verification.png) | Published |
| E04-13 | Guest isolation settings | [Screenshot](guest-isolation.png) | Published |
| E04-14 | Virtual hardware isolation | [Screenshot](hardware-isolation.png) | Published |
| E04-15 | Snapshot verification | [Screenshot](snapshot-verification.png) | Published |

## Evidence Summary

| Metric | Result |
|---|---:|
| Indexed evidence items | 15 |
| Published screenshots | 14 |
| Text-reported verification results | 1 |
| Original baseline artifacts collected | 6 |
| SHA-256 manifest entries | 6 |
| Local suspicious sample executions | 0 |

## Evidence Integrity

Six original baseline artifacts were collected and recorded in a SHA-256 manifest:

- Process Monitor capture (PML)
- Process Explorer baseline (TXT)
- Autoruns baseline (ARN)
- Sysmon operational event log (EVTX)
- Sysmon active configuration (TXT)
- Sysmon custom configuration (XML)

Original forensic artifacts and the integrity manifest are retained locally.

Published screenshots are sanitized documentation copies and are not substitutes for the original forensic artifacts.

## Evidence Handling Policy

- Preserve original evidence without modification.
- Sanitize copies before public publication.
- Redact personal information and sensitive infrastructure details.
- Do not publish suspicious executables or unauthorized game files.
- Distinguish original evidence from generated illustrations.
- Retain raw forensic artifacts locally.
- Document missing evidence rather than reconstructing or fabricating it.

## Limitations

The Sysinternals signature verification result was reported during the investigation, but an original screenshot of that result was not retained for publication.

Final Defender protection, display acceleration and virtual media disconnection verification remain outstanding.

## Investigation Status

All evidence collected during this phase represents pre-execution sandbox preparation and validation.

No suspicious samples were executed during Phase 4.

The collected evidence does not establish the maliciousness or safety of the original installer.

## Related Documentation

- [Main Project README](../../README.md)
- [Phase 4 Technical Report](../../docs/phase-04-local-sandbox.md)
- [Sandbox Architecture](../../docs/sandbox-architecture.md)
- [Lessons Learned](../../docs/lessons-learned.md)
- [Custom Sysmon Configuration](../../configurations/sysmon-lab-config.xml)
