# Agent Setup and Connectivity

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

## Diagram Renderer

An editable schematic renderer is available in [`tools/render-architecture.ps1`](../tools/render-architecture.ps1). It renders the lab topology using simple device symbols and text labels. It requires Windows PowerShell and System.Drawing.

```powershell
# Save a separate render without replacing the supplied architecture image.
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\render-architecture.ps1

# Explicitly replace the README image after reviewing the render.
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\render-architecture.ps1 -OutputPath .\Architecture.png
```

[Back to project overview](../README.md)
