# Phase 4 — Supporting Evidence

## Overview

This directory contains selected supporting evidence from the deployment, security hardening and validation of the local malware-analysis sandbox.

**Collection Date:** December 20–21, 2026

## Evidence Index

| ID | Evidence Description | Suggested Filename |
|---|---|---|
| E04-01 | VMware installer SHA-256 and Authenticode verification | vmware-installer-verification.png |
| E04-02 | VMware Workstation 26H2 upgrade confirmation | vmware-upgrade-verified.png |
| E04-03 | Sysinternals digital signature verification | sysinternals-signature-verification.png |
| E04-04 | Sysinternals transfer integrity verification | sysinternals-hash-verification.png |
| E04-05 | Guest Windows update and servicing stack verification | guest-patch-verification.png |
| E04-06 | Process Monitor configuration and baseline | procmon-baseline.png |
| E04-07 | Process Explorer investigation configuration | process-explorer-baseline.png |
| E04-08 | Autoruns persistence baseline | autoruns-baseline.png |
| E04-09 | Sysmon custom configuration validation | sysmon-config-validation.png |
| E04-10 | Expanded Sysmon telemetry verification | sysmon-telemetry-validation.png |
| E04-11 | Baseline evidence inventory | baseline-evidence-inventory.png |
| E04-12 | SHA-256 evidence manifest verification | evidence-manifest-verification.png |
| E04-13 | Guest isolation settings | guest-isolation.png |
| E04-14 | Virtual hardware isolation | hardware-isolation.png |
| E04-15 | Virtual machine snapshot verification | snapshot-verification.png |

Screenshots are indexed here for planned publication. Their presence in the repository must be verified separately.

## Evidence Integrity

Six original baseline artifacts were collected and recorded in a SHA-256 manifest.

- Process Monitor capture (PML)
- Process Explorer baseline (TXT)
- Autoruns baseline (ARN)
- Sysmon operational event log (EVTX)
- Sysmon active configuration (TXT)
- Sysmon custom configuration (XML)

Original evidence files and their integrity manifest are retained locally.

## Evidence Handling Policy

- Preserve original evidence without modification.
- Sanitize copies before public publication.
- Redact personal information, usernames, hostnames, internal network addresses and sensitive file paths.
- Do not publish suspicious executables or unauthorized game files.
- Clearly distinguish original evidence from generated illustrations.
- Retain raw forensic artifacts locally.

## Investigation Status

All evidence collected during this phase represents pre-execution sandbox preparation and validation.

No suspicious samples were executed during Phase 4. This evidence does not establish the maliciousness or safety of the original installer.
