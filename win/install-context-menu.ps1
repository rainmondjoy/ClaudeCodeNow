#requires -version 5.1
[CmdletBinding()]
param(
    [string]$LauncherPath = (Join-Path $PSScriptRoot "claude-code-now.ps1"),
    [string]$IconPath = (Join-Path $PSScriptRoot "ClaudeCodeNow.ico"),
    [string]$MenuText = "以此路径开启 Claude Code"
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = "Stop"

function Assert-X64Windows {
    $arch = if ($env:PROCESSOR_ARCHITEW6432) {
        $env:PROCESSOR_ARCHITEW6432
    }
    else {
        $env:PROCESSOR_ARCHITECTURE
    }

    if ($arch -ne "AMD64") {
        throw "Claude Code Now for Windows only supports x64. Current architecture: $arch"
    }
}

function Set-RegistryDefaultValue {
    param(
        [string]$Path,
        [string]$Value
    )

    $item = Get-Item -LiteralPath $Path
    $item.SetValue("", $Value, [Microsoft.Win32.RegistryValueKind]::String)
}

Assert-X64Windows

$resolvedLauncher = (Resolve-Path -LiteralPath $LauncherPath).ProviderPath
$resolvedIcon = $null
if (Test-Path -LiteralPath $IconPath -PathType Leaf) {
    $resolvedIcon = (Resolve-Path -LiteralPath $IconPath).ProviderPath
}
$baseCommand = 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File "{0}"' -f $resolvedLauncher

$entries = @(
    @{
        Path = "HKCU:\Software\Classes\Directory\Background\shell\ClaudeCodeNow"
        Command = "$baseCommand `"%V`""
    },
    @{
        Path = "HKCU:\Software\Classes\Directory\shell\ClaudeCodeNow"
        Command = "$baseCommand `"%1`""
    },
    @{
        Path = "HKCU:\Software\Classes\Drive\shell\ClaudeCodeNow"
        Command = "$baseCommand `"%1`""
    }
)

foreach ($entry in $entries) {
    $shellKey = New-Item -Path $entry.Path -Force
    $shellKey.SetValue("", $MenuText, [Microsoft.Win32.RegistryValueKind]::String)
    $shellKey.SetValue("MUIVerb", $MenuText, [Microsoft.Win32.RegistryValueKind]::String)
    $shellKey.SetValue("Position", "Top", [Microsoft.Win32.RegistryValueKind]::String)
    if ($resolvedIcon) {
        $shellKey.SetValue("Icon", $resolvedIcon, [Microsoft.Win32.RegistryValueKind]::String)
    }

    $commandKey = New-Item -Path (Join-Path $entry.Path "command") -Force
    $commandKey.SetValue("", $entry.Command, [Microsoft.Win32.RegistryValueKind]::String)
}

Write-Host "Installed Claude Code Now context menu for Windows x64."
Write-Host "Launcher: $resolvedLauncher"
