# Phase 2: Detection engineering

**Status: Experimental — not validated against live endpoint telemetry.**

## Objective
Translate the hosts-file modification behavior reported in the original installer investigation into reusable defensive detection logic. The Windows hosts file can override normal DNS resolution. Unauthorized changes can redirect or block traffic. A change is not automatically malicious.

## Detection files

| File | Telemetry | What it detects |
|---|---|---|
| `suspicious-hosts-modification.yml` | Windows file events | Creation or overwrite targeting the hosts file |
| `splunk-detection.spl` | Sysmon Event ID 11 | Same file activity in Splunk |
| `crowdstrike-detection.cql` | Falcon Advanced Event Search, ProcessRollup2 | Process command lines explicitly referencing the hosts path; a hunting lead, not proof of a write |

The Sigma and SPL rules do not guarantee detection of every in-place edit. The Falcon query can miss programs that construct paths internally or use relative paths. It can also match read-only commands. No query is a production-ready control. Adapt Splunk source and field mappings to your lab. Validate Falcon field availability and syntax against your tenant before deployment.

## Safe validation plan

Do not execute the investigated installer or alter the real hosts file. Use synthetic events in a disposable lab or test index. Use a narrow time range and confirm baseline telemetry first. Expected outcomes below are predictions, not observed results.

| Test | Example event | Expected result |
|---|---|---|
| Positive file event | TargetFilename = C:\Windows\System32\drivers\etc\hosts | Sigma/SPL match |
| Negative file event | TargetFilename = C:\Temp\hosts | Sigma/SPL do not match |
| Negative suffix | TargetFilename = C:\Windows\System32\drivers\etc\hosts.bak | Sigma/SPL do not match |
| Positive command line | cmd.exe /c type C:\Windows\System32\drivers\etc\hosts | CQL matches; read-only, not a confirmed modification |
| Negative command line | cmd.exe /c echo hello | CQL does not match |

Record actual results, query versions, telemetry sources, date, and any tuning changes. Keep synthetic records clearly labeled. Falcon synthetic examples should not be described as actual sensor events.

## Analyst triage
1. Identify the endpoint, user, process, parent process, and command line.
2. Review the executable's hash, signature, and origin.
3. Determine whether the hosts file was actually modified using trusted file monitoring or a known-good baseline.
4. Check the new entries and related network activity. Do not visit suspicious destinations.
5. Check approved change records and known administration tools.
6. Escalate unauthorized changes following the incident response process.

## Tuning and limitations
Start broadly. Document known legitimate administrative activity before adding narrow exclusions. Avoid blanket exclusions for cmd.exe, PowerShell, or installers. Sysmon configuration must include relevant file events. Falcon telemetry and query limits may affect coverage. No live tests have been performed.

## References
- [Microsoft Sysmon](https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon)
- [Sigma rule specification](https://sigmahq.io/sigma-specification/specification/sigma-rules-specification.html)
- [Splunk Sysmon threat hunting](https://www.splunk.com/en_us/blog/security/threat-hunting-sysmon-event-codes.html)
- [CrowdStrike ProcessRollup2 examples](https://github.com/CrowdStrike/logscale-community-content/blob/main/Queries-Only/Helpful-CQL-Queries/ProcessRollup2%20Curation.md)
