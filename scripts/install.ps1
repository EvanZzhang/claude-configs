# =============================================================================
# Claude Code Configuration Installer (PowerShell)
# =============================================================================
# Installs the claude-configs configuration files to $env:USERPROFILE\.claude\
#
# Usage:
#   .\scripts\install.ps1           # Copy mode (default)
#   .\scripts\install.ps1 -Link     # Symlink mode (for development)
#   .\scripts\install.ps1 -Help     # Show help
#
# Requirements:
#   - Claude Code CLI (https://docs.anthropic.com/en/docs/claude-code)
#   - PowerShell 5.1+ (Windows) or PowerShell 7+ (cross-platform)
#   - Admin privileges required for symlink mode on some Windows versions
# =============================================================================

[CmdletBinding()]
param(
    [switch]$Link,
    [switch]$Help
)

# ---------------------------------------------------------------------------
# Strict mode
# ---------------------------------------------------------------------------
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ---------------------------------------------------------------------------
# Color output helpers
# ---------------------------------------------------------------------------
function Write-Info {
    param([string]$Message)
    Write-Host "[INFO]    " -ForegroundColor Blue -NoNewline
    Write-Host $Message
}

function Write-Success {
    param([string]$Message)
    Write-Host "[OK]      " -ForegroundColor Green -NoNewline
    Write-Host $Message
}

function Write-Warn {
    param([string]$Message)
    Write-Host "[WARN]    " -ForegroundColor Yellow -NoNewline
    Write-Host $Message
}

function Write-Err {
    param([string]$Message)
    Write-Host "[ERROR]   " -ForegroundColor Red -NoNewline
    Write-Host $Message
}

function Write-Header {
    param([string]$Message)
    Write-Host ""
    Write-Host "==> $Message" -ForegroundColor Cyan
}

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------
$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$TargetDir = Join-Path $env:USERPROFILE ".claude"
$BackupDir = Join-Path $env:USERPROFILE ".claude.backup.$Timestamp"

# Resolve the repo root directory (parent of the scripts\ directory)
$ScriptPath = $MyInvocation.MyCommand.Path
if (-not $ScriptPath) {
    $ScriptPath = $MyInvocation.MyCommand.Definition
}
if (-not $ScriptPath) {
    # Fallback: assume script is run from repo root
    $ScriptPath = Join-Path (Get-Location) "scripts\install.ps1"
}
$ScriptDir = Split-Path -Parent $ScriptPath
$RepoRoot = Split-Path -Parent $ScriptDir
$SourceDir = Join-Path $RepoRoot ".claude"

$InstallMode = if ($Link) { "link" } else { "copy" }

# Directories to install
$ComponentDirs = @("agents", "commands", "contexts", "hooks", "plugins", "rules", "skills")

# ---------------------------------------------------------------------------
# Usage / help
# ---------------------------------------------------------------------------
function Show-Help {
    Write-Host ""
    Write-Host "Claude Code Configuration Installer (PowerShell)" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "USAGE" -ForegroundColor White
    Write-Host "    .\scripts\install.ps1 [OPTIONS]"
    Write-Host ""
    Write-Host "OPTIONS" -ForegroundColor White
    Write-Host "    -Link       Create symlinks to repo files (development mode)"
    Write-Host "    -Help       Show this help message"
    Write-Host "    (default)   Copy files to ~\.claude\"
    Write-Host ""
    Write-Host "EXAMPLES" -ForegroundColor White
    Write-Host "    # Standard installation (copies files)"
    Write-Host "    .\scripts\install.ps1"
    Write-Host ""
    Write-Host "    # Development mode (symlinks so edits reflect immediately)"
    Write-Host "    .\scripts\install.ps1 -Link"
    Write-Host ""
    Write-Host "WHAT GETS INSTALLED" -ForegroundColor White
    Write-Host "    ~\.claude\"
    Write-Host "      agents\        Agent definitions (planner, architect, tdd-guide, etc.)"
    Write-Host "      commands\      Slash commands (/plan, /tdd, /verify, etc.)"
    Write-Host "      contexts\      Context modes (dev, review, research)"
    Write-Host "      hooks\         Hook configurations (pre/post tool use)"
    Write-Host "      plugins\       Plugin references"
    Write-Host "      rules\         Coding rules (auto-loaded)"
    Write-Host "      skills\        Skill definitions (coding-standards, security-review, etc.)"
    Write-Host ""
}

# ---------------------------------------------------------------------------
# Pre-flight checks
# ---------------------------------------------------------------------------
function Test-Prerequisites {
    Write-Header "Checking prerequisites"

    # Check that the source .claude directory exists
    if (-not (Test-Path $SourceDir -PathType Container)) {
        Write-Err "Source directory not found: $SourceDir"
        Write-Err "Please run this script from the cloned claude-configs repository."
        exit 1
    }
    Write-Success "Source directory found: $SourceDir"

    # Check if Claude Code CLI is installed (optional but recommended)
    $claudeCmd = Get-Command "claude" -ErrorAction SilentlyContinue
    if ($claudeCmd) {
        try {
            $claudeVersion = & claude --version 2>$null
            if (-not $claudeVersion) { $claudeVersion = "unknown" }
        } catch {
            $claudeVersion = "unknown"
        }
        Write-Success "Claude Code CLI found (version: $claudeVersion)"
    } else {
        Write-Warn "Claude Code CLI not found in PATH."
        Write-Warn "Install it first: npm install -g @anthropic-ai/claude-code"
        Write-Warn "Continuing installation anyway (configs will be ready when CLI is installed)."
    }

    # For symlink mode, check admin privileges on older Windows
    if ($Link) {
        $isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
            [Security.Principal.WindowsBuiltInRole]::Administrator
        )
        if (-not $isAdmin) {
            Write-Warn "Symlink mode may require administrator privileges on some Windows versions."
            Write-Warn "If installation fails, try running PowerShell as Administrator."
        }
    }
}

# ---------------------------------------------------------------------------
# Backup existing configuration
# ---------------------------------------------------------------------------
function Backup-ExistingConfig {
    Write-Header "Checking existing configuration"

    if (Test-Path $TargetDir -PathType Container) {
        # Check if it is a real directory (not a symlink to a directory)
        Write-Info "Existing ~\.claude\ directory found."
        Write-Info "Creating backup at: $BackupDir"

        Copy-Item -Path $TargetDir -Destination $BackupDir -Recurse -Force
        Write-Success "Backup created: $BackupDir"
    } else {
        Write-Info "No existing ~\.claude\ directory found. Skipping backup."
    }
}

# ---------------------------------------------------------------------------
# Install via copy
# ---------------------------------------------------------------------------
function Install-Copy {
    Write-Header "Installing configuration (copy mode)"

    # Create target directory if it does not exist
    if (-not (Test-Path $TargetDir)) {
        New-Item -Path $TargetDir -ItemType Directory -Force | Out-Null
    }

    foreach ($dir in $ComponentDirs) {
        $src = Join-Path $SourceDir $dir
        $dst = Join-Path $TargetDir $dir

        if (Test-Path $src -PathType Container) {
            # Remove existing directory to avoid stale files
            if (Test-Path $dst) {
                Remove-Item -Path $dst -Recurse -Force
            }
            Copy-Item -Path $src -Destination $dst -Recurse -Force
            Write-Success "Copied: $dir\"
        } else {
            Write-Warn "Source directory not found, skipping: $dir\"
        }
    }

    Write-Success "All configuration files copied to $TargetDir"
}

# ---------------------------------------------------------------------------
# Install via symlink
# ---------------------------------------------------------------------------
function Install-Link {
    Write-Header "Installing configuration (symlink mode)"

    # Create target directory if it does not exist
    if (-not (Test-Path $TargetDir)) {
        New-Item -Path $TargetDir -ItemType Directory -Force | Out-Null
    }

    foreach ($dir in $ComponentDirs) {
        $src = Join-Path $SourceDir $dir
        $dst = Join-Path $TargetDir $dir

        if (Test-Path $src -PathType Container) {
            # Remove existing directory or symlink
            if (Test-Path $dst) {
                $item = Get-Item $dst -Force
                if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
                    # It is a symlink; remove it
                    $item.Delete()
                } else {
                    Remove-Item -Path $dst -Recurse -Force
                }
            }

            try {
                New-Item -Path $dst -ItemType SymbolicLink -Value $src -Force | Out-Null
                Write-Success "Linked: $dir\ -> $src"
            } catch {
                Write-Err "Failed to create symlink for $dir\. Error: $_"
                Write-Warn "Falling back to copy for this directory."
                Copy-Item -Path $src -Destination $dst -Recurse -Force
                Write-Success "Copied (fallback): $dir\"
            }
        } else {
            Write-Warn "Source directory not found, skipping: $dir\"
        }
    }

    Write-Success "All configuration directories processed at $TargetDir"
    Write-Info "Changes in the repo will be reflected immediately (for symlinked dirs)."
}

# ---------------------------------------------------------------------------
# Validate installation
# ---------------------------------------------------------------------------
function Test-Installation {
    Write-Header "Validating installation"

    $allOk = $true

    foreach ($dir in $ComponentDirs) {
        $path = Join-Path $TargetDir $dir
        if (Test-Path $path) {
            $count = (Get-ChildItem -Path $path -File -Recurse -ErrorAction SilentlyContinue).Count
            Write-Success "$dir\ ($count files)"
        } else {
            Write-Warn "$dir\ is missing"
            $allOk = $false
        }
    }

    # List installed agents
    Write-Host ""
    Write-Info "Installed agents:"
    $agentsDir = Join-Path $TargetDir "agents"
    if (Test-Path $agentsDir) {
        Get-ChildItem -Path $agentsDir -Filter "*.md" | ForEach-Object {
            $name = $_.BaseName
            Write-Host "  - $name" -ForegroundColor Cyan
        }
    }

    # List installed commands
    Write-Host ""
    Write-Info "Installed commands:"
    $commandsDir = Join-Path $TargetDir "commands"
    if (Test-Path $commandsDir) {
        Get-ChildItem -Path $commandsDir -Filter "*.md" | ForEach-Object {
            $name = $_.BaseName
            Write-Host "  - /$name" -ForegroundColor Cyan
        }
    }

    # List installed skills
    Write-Host ""
    Write-Info "Installed skills:"
    $skillsDir = Join-Path $TargetDir "skills"
    if (Test-Path $skillsDir) {
        Get-ChildItem -Path $skillsDir -Directory | ForEach-Object {
            Write-Host "  - $($_.Name)" -ForegroundColor Cyan
        }
    }

    # List installed rules
    Write-Host ""
    Write-Info "Installed rules:"
    $rulesDir = Join-Path $TargetDir "rules"
    if (Test-Path $rulesDir) {
        Get-ChildItem -Path $rulesDir -Filter "*.md" | ForEach-Object {
            $name = $_.BaseName
            Write-Host "  - $name" -ForegroundColor Cyan
        }
    }

    Write-Host ""
    if ($allOk) {
        Write-Success "Installation validated successfully!"
    } else {
        Write-Warn "Some components may be missing. Check warnings above."
    }
}

# ---------------------------------------------------------------------------
# Print summary
# ---------------------------------------------------------------------------
function Show-Summary {
    Write-Header "Installation complete!"

    Write-Host ""
    Write-Host "Mode:        " -ForegroundColor Green -NoNewline
    Write-Host $InstallMode
    Write-Host "Target:      " -ForegroundColor Green -NoNewline
    Write-Host $TargetDir
    if (Test-Path $BackupDir -ErrorAction SilentlyContinue) {
        Write-Host "Backup:      " -ForegroundColor Green -NoNewline
        Write-Host $BackupDir
    }

    Write-Host ""
    Write-Info "Next steps:"
    Write-Host "  1. Open a terminal and run: " -NoNewline
    Write-Host "claude" -ForegroundColor White
    Write-Host "  2. Try a command: " -NoNewline
    Write-Host "/plan" -ForegroundColor White -NoNewline
    Write-Host " or " -NoNewline
    Write-Host "/tdd" -ForegroundColor White
    Write-Host "  3. Rules in ~\.claude\rules\ are loaded automatically."

    Write-Host ""
    Write-Info "To uninstall, remove ~\.claude\ or restore from backup:"
    if (Test-Path $BackupDir -ErrorAction SilentlyContinue) {
        Write-Host "  Remove-Item -Recurse -Force '$TargetDir'; Move-Item '$BackupDir' '$TargetDir'" -ForegroundColor White
    } else {
        Write-Host "  Remove-Item -Recurse -Force '$TargetDir'" -ForegroundColor White
    }
    Write-Host ""
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
function Main {
    if ($Help) {
        Show-Help
        return
    }

    Write-Host ""
    Write-Host "Claude Code Configuration Installer (PowerShell)" -ForegroundColor Cyan
    Write-Host "=================================================" -ForegroundColor Cyan

    Test-Prerequisites
    Backup-ExistingConfig

    if ($Link) {
        Install-Link
    } else {
        Install-Copy
    }

    Test-Installation
    Show-Summary
}

# Run
Main
