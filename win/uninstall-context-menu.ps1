#requires -version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version 2.0
$ErrorActionPreference = "Stop"

$keys = @(
    "HKCU:\Software\Classes\Directory\Background\shell\ClaudeCodeNow",
    "HKCU:\Software\Classes\Directory\shell\ClaudeCodeNow",
    "HKCU:\Software\Classes\Drive\shell\ClaudeCodeNow"
)

foreach ($key in $keys) {
    Remove-Item -LiteralPath $key -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "Removed Claude Code Now context menu entries."
