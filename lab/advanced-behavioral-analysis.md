# Phase 3 — Advanced Behavioral Analysis and Threat Validation

**Date:** December 18, 2026  
**Sample:** `setup.exe`  
**SHA-256:** `4cecbd442877a820788c8b59ddaa9ab333a9fef6802ee57d9966dc7a86aa7e8d`

## Objective

Investigate the evidence behind automated malware classifications before making a decision about an untrusted game installer. No local execution was required for this review.

## Methodology and evidence

- Local Microsoft Defender custom scan: zero detections.
- VirusTotal: 6/69 detections; local SHA-256 matched the reported sample.
- PowerShell: installer unsigned; all six BIN files matched the bundled MD5 manifest.
- ANY.RUN: Windows 10 startup failed; Windows 11 required an upgrade. No new behavioral evidence collected.
- Hybrid Analysis: existing Windows 10 and Windows 11 sandbox reports classified the sample as malicious. Aggregate score 100/100; AV 1/28; 7 malicious, 19 suspicious and 276 informational indicators.
- Reviewed selected expanded indicator details from the Hybrid Analysis export (pages 5–18, with earlier screenshots and reports for context). This is a targeted review, not an exhaustive audit of the entire 165-page export.

## Evidence-based reassessment

| Finding | Observed evidence | Analyst interpretation |
|---|---|---|
| Suspended process creation (T1055) | setup.tmp launches Edge with a repack-related shortened URL (p. 5). | Suspicious primitive; does not establish malicious code execution in Edge. |
| Cross-process memory writes (T1055) | Repeated 0x11C0 and 0x08 byte writes to multiple installer-related processes and Edge (p. 6). | Pattern may reflect common initialization or instrumentation; actual purpose and contents unverified. |
| Malicious domain references | fitgirl-repacks[.]website and fitgirl-repacks[.]cc extracted, explicitly not contacted (p. 6). | Consistent with previously observed hosts redirection list. Not evidence of actual connections to those domains. |
| Hosts file modification | hosts.exe writes to Windows hosts file (pp. 6–7); earlier command evidence maps purported imitation sites to 109.94.209.70. | Actual configuration modification corroborated. Destination ownership, complete change set and authorization unverified. |
| Low DNS TTL | Multiple domains including advertising and Google services (pp. 7–8). | Low TTL alone does not demonstrate command-and-control. |
| HTTP POST / possible exfiltration | bit.ly /preview_page/beacon, Edge user agent, page-view/ad events and browser/device/geographic metadata (pp. 8–10); additional browser-style YouTube requests appear under the general POST indicator (pp. 14–18). | Visible requests are consistent with browser analytics. Process-level attribution and full network activity not established; no proof of credential theft from these excerpts. |
| Registry persistence (T1547) | RestartManager registration referencing dxwebsetup.exe; UninstallString and QuietUninstallString referencing unins000.exe (p. 11). | These particular entries are consistent with installation/uninstallation, not demonstrated startup persistence. |
| Dropped files | Hybrid Analysis labels several installer components malicious; some have familiar utility names (pp. 3–4). | Individual binaries, hashes and verdict provenance remain unverified. Familiar names do not establish trust. |

## Lab preparation and constraints

A dedicated Proxmox Windows VM was cloned and renamed. 8 GiB RAM configured; 4 cores and network disconnect selected. Saved CPU and network configuration still require verification. The existing 80 GB disk is insufficient for the full package. Available local-lvm capacity was 132.36 GB; backup storage had 91.48 GB free and was configured for backups only. No disk expansion or sample execution in this VM was established. Cloud reports were used to avoid additional storage expense and local exposure.

## Limitations

The full compressed game payload, launcher, runners and publisher authenticity remain unverified. Matching hashes demonstrate consistency with the supplied manifest, not safety. Automated scores and ATT&CK mappings are not independent proof of a successful attack. Individual sandbox findings may overlap or reflect browser or sandbox activity. No full installation or independent reproduction has been documented.

## Disposition

**Suspicious / high-risk — execution not recommended on a personal endpoint.** Several initially alarming indicators have plausible installer or browser-related explanations, but unresolved cross-process writes, system configuration changes, unverified components and incomplete payload coverage prevent clearance. The platform's malicious verdict remains distinct from the analyst's evidence-based assessment.

## References

- [VirusTotal sample](https://www.virustotal.com/gui/file/4cecbd442877a820788c8b59ddaa9ab333a9fef6802ee57d9966dc7a86aa7e8d)
- [Hybrid Analysis sample](https://hybrid-analysis.com/sample/4cecbd442877a820788c8b59ddaa9ab333a9fef6802ee57d9966dc7a86aa7e8d)
- Local PowerShell and Proxmox screenshots; VirusTotal Behavior and Relations exports; Hybrid Analysis expanded report, reviewed December 18, 2026. Raw reports, session identifiers, personal paths and executable samples are intentionally excluded from this public write-up.
