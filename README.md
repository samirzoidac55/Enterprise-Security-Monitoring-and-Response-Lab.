# SOC Lab | Security Monitoring & Incident Response

An open-source Security Operations Center lab designed to explore the full incident lifecycle: collecting endpoint and network telemetry, detecting suspicious activity, enriching alerts, and coordinating investigation and response.

The architecture brings together Wazuh, the Elastic Stack, pfSense, Snort, Zeek, Shuffle, TheHive, Cortex, and MISP in a single learning environment.

## Project Scope

This repository documents the lab architecture and the role of each component. It currently contains the architecture diagram and this project overview. Deployment scripts, configuration exports, detection rules, and test results are not yet included.

## Architecture

![SOC lab architecture showing endpoint agents, network monitoring, SIEM, automation, and incident response platforms](Architecture.png)

The design combines two sources of visibility: endpoint events collected through Wazuh agents and network activity observed through the firewall and network sensors. Centralized analysis supports alert triage, while automation and threat intelligence services support investigation.

## Technology Stack

| Layer | Components | Role in the lab |
| --- | --- | --- |
| Endpoint telemetry | Wazuh agents | Collect security events from Windows and Linux systems. |
| Central monitoring | Wazuh server, indexer, and dashboard | Analyze endpoint events and provide centralized alert visibility. |
| Log analytics | Elasticsearch, Logstash, Kibana | Support log ingestion, search, and visualization. |
| Network perimeter | pfSense | Route and filter traffic between lab segments. |
| Intrusion detection | Snort | Inspect network traffic and generate intrusion alerts. |
| Network analysis | Zeek and custom detection scripts | Produce network telemetry and identify suspicious behavior. |
| Workflow automation | Shuffle | Orchestrate alert enrichment, notifications, and case creation. |
| Case management | TheHive | Organize investigations, observables, and response tasks. |
| Observable analysis | Cortex | Run analyzers to support investigation and enrichment. |
| Threat intelligence | MISP | Organize and share indicators of compromise and threat context. |
| External enrichment | VirusTotal API | Add reputation context for supported observables. |
| Notifications | Gmail API | Deliver workflow-generated alert notifications. |
| Attack simulation | Kali Linux | Generate controlled activity for detection exercises. |

## Lab Systems

The endpoint environment covers a mix of operating systems and roles:

- **Windows Server 2016:** domain controller with a Wazuh agent.
- **Windows client:** workstation telemetry and investigation exercises.
- **Ubuntu:** Linux endpoint monitoring.
- **Parrot OS:** additional Linux workstation coverage.
- **Kali Linux:** dedicated attack simulation system.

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
| TheHive, Cortex, and MISP | Support observable analysis and threat intelligence exchange. |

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
| Controlled network discovery | Snort alerts, Zeek records, and firewall logs. |
| Observable enrichment | Workflow execution details and returned reputation context. |
| Alert-to-case automation | Source alert, created case, observables, and notification outcome. |

These exercises are validation ideas; this repository does not currently include execution evidence or measured detection results. Run simulations only against systems you own or are explicitly authorized to test, within an isolated lab network.

## Repository Contents

```text
SOC-Lab/
|-- Architecture.png    # SOC architecture diagram
`-- README.md           # Project overview and component documentation
```

## Roadmap

- Publish deployment instructions and component version details.
- Add sanitized configuration examples and integration workflows.
- Include custom Zeek scripts and sample detection rules.
- Map validated detection scenarios to MITRE ATT&CK techniques.
- Explore YARA-based analysis and Suricata integration.
- Automate indicator ingestion from MISP into detection workflows.
- Document repeatable validation scenarios and investigation outcomes.

## Author

**BOUSSETA HATIM**
