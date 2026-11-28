# Author: Samir AITSAID
<# Install a locally downloaded, signed Wazuh 4.x MSI on a lab endpoint. #>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][ValidatePattern('^[A-Za-z0-9][A-Za-z0-9.:-]*$')][string]$Manager,
    [Parameter(Mandatory)][ValidatePattern('^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$')][string]$AgentName,
    [Parameter(Mandatory)][string]$PackagePath
)
$ErrorActionPreference = 'Stop'
$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { throw 'Run PowerShell as Administrator.' }
if (Get-Service WazuhSvc -ErrorAction SilentlyContinue) { throw 'Wazuh is already installed. Use its supported upgrade or reconfiguration procedure.' }
$package = (Resolve-Path -LiteralPath $PackagePath).Path
if ([IO.Path]::GetExtension($package) -ne '.msi') { throw 'PackagePath must reference a Wazuh MSI.' }
$signature = Get-AuthenticodeSignature -LiteralPath $package
if ($signature.Status -ne 'Valid' -or $signature.SignerCertificate.Subject -notmatch 'Wazuh') { throw 'A valid Wazuh publisher signature is required.' }
if ($PSCmdlet.ShouldProcess($AgentName, "Install Wazuh agent and connect to $Manager")) {
    $arguments = '/i "{0}" /qn /norestart WAZUH_MANAGER="{1}" WAZUH_AGENT_NAME="{2}"' -f $package,$Manager,$AgentName
    $process = Start-Process msiexec.exe -ArgumentList $arguments -Wait -PassThru
    if ($process.ExitCode -notin @(0,3010)) { throw "Installer failed with exit code $($process.ExitCode)." }
    Start-Service WazuhSvc
    Get-Service WazuhSvc
    if ($process.ExitCode -eq 3010) { Write-Warning 'Installation requires a reboot.' }
    Write-Output 'Confirm enrollment and recent events in the Wazuh dashboard; a running service alone does not prove connectivity.'
}
