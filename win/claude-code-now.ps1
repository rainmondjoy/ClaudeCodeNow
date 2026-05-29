#requires -version 5.1
[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Path
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = "Stop"

$AppName = "Claude Code Now"
$LogDir = Join-Path $env:LOCALAPPDATA "ClaudeCodeNow"
$LogFile = Join-Path $LogDir "ClaudeCodeNow.log"

function Write-ClaudeCodeNowLog {
    param([string]$Message)

    if (-not (Test-Path -LiteralPath $LogDir -PathType Container)) {
        New-Item -ItemType Directory -Path $LogDir -Force | Out-Null
    }

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -LiteralPath $LogFile -Value "[$timestamp] $Message"
}

function Show-ClaudeCodeNowError {
    param([string]$Message)

    try {
        Add-Type -AssemblyName PresentationFramework -ErrorAction Stop
        [System.Windows.MessageBox]::Show($Message, $AppName, "OK", "Error") | Out-Null
    }
    catch {
        Write-Error $Message
    }
}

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

function Resolve-TargetPath {
    param([string]$Candidate)

    if ([string]::IsNullOrWhiteSpace($Candidate)) {
        return (Get-Location).ProviderPath
    }

    try {
        $item = Get-Item -LiteralPath $Candidate -ErrorAction Stop
    }
    catch {
        return (Get-Location).ProviderPath
    }

    if ($item.PSIsContainer) {
        return $item.FullName
    }

    return $item.DirectoryName
}

function Resolve-ClaudeCommand {
    if ($env:CLAUDE_BIN -and (Test-Path -LiteralPath $env:CLAUDE_BIN -PathType Leaf)) {
        return (Resolve-Path -LiteralPath $env:CLAUDE_BIN).ProviderPath
    }

    $command = Get-Command claude.cmd, claude.exe, claude -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($command) {
        return $command.Source
    }

    $candidateRoots = @(
        $env:APPDATA,
        $env:LOCALAPPDATA,
        $env:ProgramFiles,
        ${env:ProgramFiles(x86)}
    ) | Where-Object { $_ }

    $candidates = New-Object System.Collections.Generic.List[string]
    foreach ($root in $candidateRoots) {
        $candidates.Add((Join-Path $root "npm\claude.cmd"))
        $candidates.Add((Join-Path $root "npm\claude.exe"))
        $candidates.Add((Join-Path $root "nodejs\claude.cmd"))
        $candidates.Add((Join-Path $root "nodejs\claude.exe"))
    }

    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            return (Resolve-Path -LiteralPath $candidate).ProviderPath
        }
    }

    return $null
}

function Quote-CmdArgument {
    param([string]$Value)

    '"' + ($Value -replace '"', '\"') + '"'
}

function Start-ClaudeTerminal {
    param(
        [string]$TargetPath,
        [string]$ClaudeCommand
    )

    $quotedClaude = Quote-CmdArgument $ClaudeCommand
    $windowsTerminal = Get-Command wt.exe -ErrorAction SilentlyContinue

    if ($windowsTerminal) {
        $wtArgs = @(
            "-d",
            (Quote-CmdArgument $TargetPath),
            "cmd.exe",
            "/k",
            $quotedClaude
        ) -join " "

        Start-Process -FilePath $windowsTerminal.Source -ArgumentList $wtArgs
        return
    }

    Start-Process -FilePath "cmd.exe" -WorkingDirectory $TargetPath -ArgumentList "/k $quotedClaude"
}

try {
    Assert-X64Windows

    $targetPath = Resolve-TargetPath -Candidate $Path
    Write-ClaudeCodeNowLog "launch requested: $targetPath"

    $claudeCommand = Resolve-ClaudeCommand
    if (-not $claudeCommand) {
        throw "Claude Code was not found. Install it first with: irm https://claude.ai/install.ps1 | iex"
    }

    Write-ClaudeCodeNowLog "claude command: $claudeCommand"
    Start-ClaudeTerminal -TargetPath $targetPath -ClaudeCommand $claudeCommand
    Write-ClaudeCodeNowLog "terminal open requested"
}
catch {
    Write-ClaudeCodeNowLog "launch failed: $($_.Exception.Message)"
    Show-ClaudeCodeNowError $_.Exception.Message
    exit 1
}
