# Selected SOC Lab Screenshots

Source: `SOC-LAB-main/Rapport.pdf` inside the downloaded `SOC-LAB-main.zip`. These are unmodified screenshots from the earlier report, not validation of the redesigned lab or the new scripts.

## Wazuh alert indices in Elastic

![Populated Wazuh alert indices](screenshots/elastic-wazuh-indices.png)

Three Wazuh alert indices show green health and stored documents. This demonstrates indexed alerts in the earlier environment, not a completed response workflow.

## Snort alerts

![Snort WAN alerts](screenshots/snort-alerts.png)

Two ICMP-related alerts are visible on the WAN interface. They do not prove a successful attack detection exercise. The screenshot includes a default-admin-password warning; resolve that in the running lab before capturing a replacement.

## Windows agent service

![Wazuh service startup on the earlier Windows endpoint](screenshots/windows-agent-service.png)

PowerShell shows the Wazuh service starting. The earlier agent is named `Win10`; this does not validate Windows 11 or Server 2022 enrollment. Confirm agent connectivity and recent events separately.

## Capture next for the redesigned lab

1. Wazuh inventory showing all four agents connected with unique names.
2. A recent event from each endpoint, including agent identity and timestamp.
3. A controlled detection with correlated endpoint, Snort, or Zeek evidence.
4. A completed Shuffle execution and the corresponding TheHive case.
5. Cortex or VirusTotal enrichment results and the resulting notification, if configured.

Do not publish credentials, tokens, API keys, or session cookies. Keep original evidence and label any crops or redactions. Configuration screens, login pages, and architecture drawings should not be presented as successful detection or response results.
