# SOC Lab | Security Monitoring & Incident Response

An open-source Security Operations Center lab designed to explore the full incident lifecycle: collecting endpoint and network telemetry, detecting suspicious activity, enriching alerts, and coordinating investigation and response.

The architecture brings together Wazuh, the Elastic Stack, pfSense, Snort, Zeek, Shuffle, TheHive, Cortex, and MISP in a single learning environment.

## Project Scope

This repository documents the lab architecture and the role of each component. It contains the architecture diagram, this project overview, and a PowerShell renderer for an editable schematic of the same topology. Agent installation helpers and a connectivity checker are included. Full-stack deployment automation, configuration exports, detection rules, and live validation results are not yet included.

## Architecture

![SOC lab architecture showing endpoint agents, network monitoring, SIEM, automation, and incident response platforms](Architecture.png)

*Solid gray lines represent network connections, dashed blue arrows represent telemetry and detections, and dotted purple arrows represent workflows and API calls. The diagram documents the intended topology; deployment and validation evidence are not included.*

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

The lab network contains four monitored hosts. Kali Linux is a separate attack simulation machine.

| System | Role | Monitoring |
| --- | --- | --- |
| Windows Server 2022 | Active Directory domain controller | Wazuh agent |
| Windows 11, workstation 1 | Domain-joined user workstation | Wazuh agent |
| Ubuntu Server | Monitored Linux server | Wazuh agent |
| Windows 11, workstation 2 | Target for lateral movement exercises | Wazuh agent |
| Kali Linux | Controlled attack simulation | Separate from the monitored endpoint group |

The second Windows workstation replaces the former Parrot OS endpoint. The design supports investigation of domain authentication, Windows host activity, Linux server events, and lateral movement between workstations.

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

## Repository Contents

```text
SOC-Lab/
|-- Architecture.png    # SOC architecture diagram
|-- README.md           # Project overview and component documentation
|-- scripts/            # Windows/Ubuntu agent installers and TCP checker
`-- tools/
    `-- render-architecture.ps1  # Editable schematic renderer
```

An editable schematic renderer is available in [`tools/render-architecture.ps1`](tools/render-architecture.ps1). It follows the topology in the supplied design using simple device symbols and text labels; it does not reproduce the vendor artwork pixel for pixel. It requires Windows PowerShell and System.Drawing.

```powershell
# Save a separate render without replacing the supplied architecture image.
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\render-architecture.ps1

# Explicitly replace the README image after reviewing the render.
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\render-architecture.ps1 -OutputPath .\Architecture.png
```

## Screenshots

The following screenshots come from the earlier lab report. They show the previous environment, rather than validation of the redesigned four-agent topology. See the [screenshot notes](docs/SCREENSHOTS.md) for context and planned captures.

### Wazuh Alert Indices in Elastic

![Elastic Index Management showing populated Wazuh alert indices](docs/screenshots/elastic-wazuh-indices.png)

Wazuh alert indices with green health and stored documents in the earlier environment.

### Snort Network Alerts

![pfSense Snort interface showing ICMP-related WAN alerts](docs/screenshots/snort-alerts.png)

Two ICMP-related WAN alerts. The capture also shows a default-password warning; it is retained as historical evidence, not a recommended configuration.

### Windows Agent Service

![Windows PowerShell showing the Wazuh agent service starting](docs/screenshots/windows-agent-service.png)

Service startup on the earlier `Win10` endpoint. Enrollment and event delivery require separate verification.

## Agent Scripts

These helpers target the four monitored endpoints, not Kali Linux. They are intended for Wazuh 4.x; choose an agent version no newer than your manager. They do not deploy the manager, create Active Directory, join workstations to the domain, or configure firewall rules.

### Windows Server 2022 and Windows 11

Download a Wazuh 4.x MSI from the [official Windows installation guide](https://documentation.wazuh.com/current/installation-guide/wazuh-agent/wazuh-agent-package-windows.html). Run the helper as Administrator; it checks the publisher signature and refuses to replace an existing agent. Use unique names such as `dc01`, `win11-01`, and `win11-02`.

```powershell
.\scripts\install-wazuh-agent.ps1 -Manager wazuh.example.test -AgentName dc01 -PackagePath C:\Packages\wazuh-agent.msi -WhatIf
# Remove -WhatIf after reviewing the installation target.
```

### Ubuntu Server

Configure the signed official Wazuh APT repository using the [Linux installation guide](https://documentation.wazuh.com/current/installation-guide/wazuh-agent/wazuh-agent-package-linux.html) first. Choose an exact compatible package version from `apt-cache madison wazuh-agent`, then run:

```bash
sudo bash scripts/install-wazuh-agent-ubuntu.sh wazuh.example.test ubuntu01 <EXACT_4.x_PACKAGE_VERSION>
```

Replace the hostname and version placeholders before running. Both installers use standard agent enrollment; a manager requiring enrollment passwords or certificate options needs additional configuration following the official guide. No credentials are embedded in these scripts.

### Connectivity Check

With Python 3 installed, run from an endpoint:

```bash
python scripts/check-wazuh-connectivity.py wazuh.example.test
```

The checker tests TCP ports 1514 (agent events) and 1515 (enrollment), with a nonzero exit code when a connection fails. Override ports with `--ports` when your deployment differs. Enrollment may intentionally be closed after provisioning. Successful TCP checks do not establish that an agent is registered or sending events; verify its status and recent events in the dashboard.

Scripts are provided for deployment on your lab machines. They have not been executed against a live SOC environment in this repository.

## Roadmap

- Publish deployment instructions and component version details.
- Add sanitized configuration examples and integration workflows.
- Include custom Zeek scripts and sample detection rules.
- Map validated detection scenarios to MITRE ATT&CK techniques.
- Explore YARA-based analysis and Suricata integration.
- Automate indicator ingestion from MISP into detection workflows.
- Document repeatable validation scenarios and investigation outcomes.

## Author

**Samir AITSAID**
