# Enterprise Security Monitoring and Response Lab

An open-source SOC lab for collecting endpoint and network events, investigating threats, and exploring automated incident response. It combines Windows and Linux monitoring with network detection, alert enrichment, and case management.

The repository includes the architecture, agent setup scripts, and screenshots from an earlier lab. The redesigned environment and response integrations still require deployment validation.

## Architecture

![SOC architecture: monitored endpoints, pfSense and Zeek, Wazuh, and response integrations](Architecture.png)

Endpoint agents and network sensors feed Wazuh. Selected alerts enter Shuffle for enrichment, notifications, and case creation in TheHive. Cortex and MISP support investigation.

## Technology Stack

| Function | Tools |
| --- | --- |
| Endpoint monitoring and log analytics | Wazuh, Elastic Stack |
| Firewall and network detection | pfSense, Snort, Zeek |
| Automation and notifications | Shuffle, Gmail |
| Investigation and enrichment | TheHive, Cortex, MISP, VirusTotal |
| Controlled attack simulation | Kali Linux |

## Monitored Endpoints

| System | Role |
| --- | --- |
| Windows Server 2022 | Active Directory domain controller |
| Windows 11 | Domain-joined workstation |
| Ubuntu Server | Linux server |
| Windows 11 | Workstation for lateral movement exercises |

All four hosts run Wazuh agents. Kali Linux is a separate simulation machine.

## Screenshots

Captures from the **earlier lab**, not validation of the redesigned endpoints. [Evidence notes and planned captures](docs/SCREENSHOTS.md).

**Wazuh alert indices in Elastic**

![Elastic showing populated Wazuh alert indices](docs/screenshots/elastic-wazuh-indices.png)

**Snort network alerts**

![Snort showing ICMP-related WAN alerts](docs/screenshots/snort-alerts.png)

**Windows agent service startup**

![Wazuh service starting on the earlier Win10 endpoint](docs/screenshots/windows-agent-service.png)

## Getting Started

Start with an existing Wazuh 4.x manager and a compatible agent package. Run these commands from the repository root; replace `wazuh.example.test` with your manager address.

```bash
# Check default event and enrollment ports from an endpoint.
python scripts/check-wazuh-connectivity.py wazuh.example.test
```

```powershell
# Preview Windows agent installation in an Administrator terminal.
.\scripts\install-wazuh-agent.ps1 -Manager wazuh.example.test -AgentName win11-01 -PackagePath C:\Packages\wazuh-agent.msi -WhatIf
```

See [agent setup](docs/SETUP.md) for prerequisites, Ubuntu installation, and verification. The scripts configure agents; they do not deploy the full SOC stack.

## Documentation

- [Agent setup and diagram rendering](docs/SETUP.md)
- [Telemetry paths, integrations, validation exercises, and roadmap](docs/ARCHITECTURE.md)
- [Screenshot evidence and capture checklist](docs/SCREENSHOTS.md)

## Author

**Samir AITSAID**
