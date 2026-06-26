# bootstrap-windows.ps1 — one-time setup for your AI coding agent (Windows)
#
# What this does (and ONLY this):
#   1. Installs the AI agent you choose.
#   2. Makes sure your computer has what that agent needs to run.
#   3. Points the agent at this project and launches it.
#
# Everything else — Python, databases, your actual app — the AGENT sets up for you
# once it's running. This script's whole job is to get you talking to the agent.
#
# If Windows blocks this script, open PowerShell and paste this one line first:
#     Set-ExecutionPolicy -Scope Process -Bypass -Force
# then run the script again.

$ErrorActionPreference = "Stop"

# Always work from the folder this script lives in.
Set-Location -Path $PSScriptRoot

function Refresh-Path {
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" +
                [System.Environment]::GetEnvironmentVariable("Path","User") + ";" +
                "$env:USERPROFILE\.local\bin" + ";" +
                "$env:LOCALAPPDATA\Antigravity"
}

Clear-Host
Write-Host "============================================================" -ForegroundColor White
Write-Host "   Welcome! Let's get your AI coding agent set up." -ForegroundColor White
Write-Host "============================================================" -ForegroundColor White
Write-Host ""
Write-Host "This takes about 10 minutes, most of it just waiting on a download."
Write-Host "I'll ask you one question, then do the rest myself."
Write-Host ""

# ---------------------------------------------------------------------------
# 1. Choose an agent
# ---------------------------------------------------------------------------
Write-Host "Which agent do you want to use?" -ForegroundColor White
Write-Host ""
Write-Host "  1) Claude Code   (Anthropic)  - most capable. Needs a paid Claude plan."
Write-Host "  2) Codex CLI     (OpenAI)     - very similar. Paid or pay-as-you-go."
Write-Host "  3) Antigravity   (Google)     - FREE with a Google account. Best way to try at `$0."
Write-Host ""
Write-Host "Not sure? Type 3 for free, or 1 for the best. You can switch later."
Write-Host ""
$choice = Read-Host "Enter 1, 2, or 3 [default: 1]"
if ([string]::IsNullOrWhiteSpace($choice)) { $choice = "1" }
Write-Host ""

# ---------------------------------------------------------------------------
# Helper: make sure Node.js is available (needed by Codex only)
# ---------------------------------------------------------------------------
function Ensure-Node {
    if (Get-Command node -ErrorAction SilentlyContinue) { return }
    Write-Host "This agent needs Node.js (a free, standard tool). Installing it..."
    winget install -e --id OpenJS.NodeJS --accept-source-agreements --accept-package-agreements
    Refresh-Path
}

# ---------------------------------------------------------------------------
# 2. Install the chosen agent + point it at this project
# ---------------------------------------------------------------------------
switch ($choice) {
    "2" {
        $agentName = "Codex CLI"
        Write-Host "Installing Codex CLI..." -ForegroundColor White
        Ensure-Node
        npm install -g "@openai/codex"
        Copy-Item AGENT.md AGENTS.md -Force      # Codex reads AGENTS.md automatically
        $launchCmd = "codex"
    }
    "3" {
        $agentName = "Antigravity CLI"
        Write-Host "Installing Antigravity CLI..." -ForegroundColor White
        Invoke-RestMethod https://antigravity.google/cli/install.ps1 | Invoke-Expression
        Refresh-Path
        Copy-Item AGENT.md AGENTS.md -Force      # Antigravity reads AGENTS.md automatically
        $launchCmd = "agy"
    }
    Default {
        $agentName = "Claude Code"
        Write-Host "Installing Claude Code..." -ForegroundColor White
        Invoke-RestMethod https://claude.ai/install.ps1 | Invoke-Expression
        Refresh-Path
        Copy-Item AGENT.md CLAUDE.md -Force      # Claude Code reads CLAUDE.md automatically
        $launchCmd = "claude"
    }
}

Write-Host ""
Write-Host "OK - $agentName is installed and pointed at this project." -ForegroundColor Green
Write-Host ""

# ---------------------------------------------------------------------------
# 3. Launch the agent
# ---------------------------------------------------------------------------
Write-Host "Starting your agent now..." -ForegroundColor White
Write-Host ""
Write-Host "  - The first time, it will ask you to log in (a browser window may open)."
Write-Host "  - Then it will introduce itself and start asking about your idea."
Write-Host "  - Just answer like you're talking to a person. There are no wrong answers."
Write-Host ""
Write-Host "If the command below isn't found, simply CLOSE this window, open a new"
Write-Host "PowerShell in this folder, and type:   $launchCmd"
Write-Host ""
Read-Host "Press Enter when you're ready to meet your agent"

# Hand the agent an opening message so IT speaks first and starts the interview,
# instead of waiting at a blank prompt. We use each tool's *interactive* seed syntax
# (never -p/--print, which would answer once and quit).
$kickoff = "I just finished setup and I'm ready to begin. Please start the first-run onboarding now: introduce yourself and ask me your first question, one at a time."

if ($launchCmd -eq "agy") {
    & $launchCmd -i $kickoff       # Antigravity: -i = seed prompt AND stay interactive
} else {
    & $launchCmd $kickoff          # Claude / Codex: positional prompt stays interactive
}
