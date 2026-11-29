# Architecture and Investigation Workflow

[Back to project overview](../README.md)

### Network and Telemetry Paths

- **Internet -> gateway -> pfSense:** the firewall connects the lab to the upstream network, with Snort providing integrated intrusion detection.
- **Lab network and Kali Linux -> pfSense:** solid links describe network connectivity; they do not imply unrestricted access between systems.
- **Observed lab traffic -> Zeek:** Zeek analyzes network activity and produces custom detections. The traffic capture or mirroring mechanism must be configured during deployment.
- **Endpoint agents, firewall logs, IDS alerts, and Zeek detections -> Wazuh Server:** these are telemetry paths, separate from the network connections.
- **Wazuh Server -> Elastic Stack:** the design includes a log integration alongside the Wazuh indexer and dashboard. Its ingestion pipeline must be configured separately.
- **Wazuh -> Shuffle -> TheHive -> Cortex -> MISP:** alerts initiate workflows, cases organize investigations, analyzers examine observables, and intelligence lookups add context.
- **Shuffle -> VirusTotal and Gmail:** external integrations provide file/URL enrichment and alert notifications.

## Detection and Response Workflow

The architecture describes the following investigation path. Exact routing and automation depend on the configuration of each integration.

1. **Collect telemetry.** Endpoint agents, pfSense, Snort, and Zeek provide host and network activity.
2. **Analyze events.** Wazuh and the log analytics stack support detection, search, and review.
3. **Trigger a workflow.** Selected alerts enter Shuffle for automated processing.
4. **Enrich observables.** VirusTotal and the threat intelligence components provide additional context where configured.
5. **Coordinate investigation.** TheHive organizes cases, with Cortex supporting observable analysis and MISP providing threat intelligence context.
6. **Notify the analyst.** Gmail notifications surface alerts and workflow outcomes for review.

## Integration Map

| Connection | Intended purpose |
| --- | --- |
| Wazuh and Elastic Stack | Centralized log analysis and visualization. |
| pfSense and Snort | Firewall visibility and intrusion detection. |
| Zeek and Wazuh | Bring network detections into centralized monitoring through custom scripts. |
| Wazuh and Shuffle | Start automated workflows from security alerts. |
| Shuffle and VirusTotal | Enrich supported observables with reputation data. |
| Shuffle and Gmail | Send alert notifications. |
| Shuffle and TheHive | Turn selected alerts into investigation cases. |
| TheHive and Cortex | Run observable analyzers during case investigation. |
| Cortex and MISP | Look up indicators and retrieve threat intelligence context. |

## Learning Objectives

- Correlate endpoint and network evidence during alert triage.
- Investigate authentication anomalies and suspicious host activity.
- Evaluate network detections against controlled attack simulations.
- Reduce repetitive analyst work through enrichment and notification workflows.
- Practice documenting cases, evidence, and response decisions.
- Identify detection gaps and use findings to improve monitoring coverage.

## Suggested Validation Exercises

| Exercise | Evidence to review |
| --- | --- |
| Failed authentication attempts against a lab account | Endpoint authentication events and related alerts. |
| Controlled lateral movement between Windows workstations | Source and destination host events, authentication logs, and correlated alerts. |
| Controlled network discovery | Snort alerts, Zeek records, and firewall logs. |
| Observable enrichment | Workflow execution details and returned reputation context. |
| Alert-to-case automation | Source alert, created case, observables, and notification outcome. |

These exercises are validation ideas; this repository does not currently include execution evidence or measured detection results. Run simulations only against systems you own or are explicitly authorized to test, within an isolated lab network.

## Roadmap

- Publish deployment instructions and component version details.
- Add sanitized configuration examples and integration workflows.
- Include custom Zeek scripts and sample detection rules.
- Map validated detection scenarios to MITRE ATT&CK techniques.
- Explore YARA-based analysis and Suricata integration.
- Automate indicator ingestion from MISP into detection workflows.
- Document repeatable validation scenarios and investigation outcomes.
