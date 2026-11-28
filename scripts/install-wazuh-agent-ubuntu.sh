#!/usr/bin/env bash
# Requires an already configured, signed official Wazuh 4.x APT repository.
set -euo pipefail
if [[ $# -ne 3 ]]; then
  echo "Usage: sudo bash $0 MANAGER AGENT_NAME EXACT_PACKAGE_VERSION" >&2
  exit 2
fi
manager=$1
agent_name=$2
version=$3
[[ $manager =~ ^[A-Za-z0-9][A-Za-z0-9.:-]*$ ]] || { echo 'Invalid manager address' >&2; exit 2; }
[[ $agent_name =~ ^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$ ]] || { echo 'Invalid agent name' >&2; exit 2; }
[[ $version =~ ^4\.[0-9]+\.[0-9]+-[0-9]+$ ]] || { echo 'Specify an exact 4.x package version, including revision.' >&2; exit 2; }
[[ $EUID -eq 0 ]] || { echo 'Run as root using sudo.' >&2; exit 1; }
. /etc/os-release
[[ $ID == ubuntu ]] || { echo 'This script supports Ubuntu only.' >&2; exit 1; }
if dpkg-query -W -f='${Status}' wazuh-agent 2>/dev/null | grep -qx 'install ok installed'; then
  echo 'Wazuh agent is already installed; use the supported upgrade/reconfiguration procedure.' >&2
  exit 1
fi
apt-get update
# APT authenticates packages using the configured repository signing keys.
WAZUH_MANAGER="$manager" WAZUH_AGENT_NAME="$agent_name" apt-get install -y "wazuh-agent=$version"
systemctl daemon-reload
systemctl enable --now wazuh-agent
systemctl --no-pager status wazuh-agent
printf '%s\n' 'Confirm enrollment and recent events in the Wazuh dashboard; service status alone does not prove connectivity.'
