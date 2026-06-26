#!/bin/bash
#
# bootstrap-mac.command — one-time setup for your AI coding agent (macOS)
#
# What this does (and ONLY this):
#   1. Installs the AI agent you choose.
#   2. Makes sure your computer has what that agent needs to run.
#   3. Points the agent at this project and launches it.
#
# Everything else — Python, databases, your actual app — the AGENT sets up for you
# once it's running. This script's whole job is just to get you talking to the agent.

set -e

# Always work from the folder this script lives in, even when double-clicked.
cd "$(dirname "$0")"

bold()  { printf "\033[1m%s\033[0m\n" "$1"; }
green() { printf "\033[1;32m%s\033[0m\n" "$1"; }
ask()   { printf "\033[1;36m%s\033[0m" "$1"; }

clear
bold "============================================================"
bold "   Welcome! Let's get your AI coding agent set up."
bold "============================================================"
echo
echo "This takes about 10 minutes, most of it just waiting on a download."
echo "I'll ask you one question, then do the rest myself."
echo

# ---------------------------------------------------------------------------
# 1. Choose an agent
# ---------------------------------------------------------------------------
bold "Which agent do you want to use?"
echo
echo "  1) Claude Code   (Anthropic)  — most capable. Needs a paid Claude plan."
echo "  2) Codex CLI     (OpenAI)     — very similar. Paid or pay-as-you-go."
echo "  3) Antigravity   (Google)     — FREE with a Google account. Best way to try at \$0."
echo
echo "Not sure? Type 3 for free, or 1 for the best. You can switch later."
echo
ask "Enter 1, 2, or 3 [default: 1]: "
read -r CHOICE
CHOICE="${CHOICE:-1}"
echo

# ---------------------------------------------------------------------------
# Helper: make sure Node.js is available (needed by Codex only)
# ---------------------------------------------------------------------------
ensure_node() {
  if command -v node >/dev/null 2>&1; then
    return
  fi
  echo "This agent needs Node.js (a free, standard tool). Setting it up..."
  if ! command -v brew >/dev/null 2>&1; then
    echo "Installing Homebrew first (the standard Mac software installer)."
    echo "It's free and safe. You may be asked for your Mac password — that's normal."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    # Make brew available in this session (Apple Silicon vs Intel paths).
    if [ -x /opt/homebrew/bin/brew ]; then eval "$(/opt/homebrew/bin/brew shellenv)"; fi
    if [ -x /usr/local/bin/brew ];  then eval "$(/usr/local/bin/brew shellenv)";  fi
  fi
  brew install node
}

# ---------------------------------------------------------------------------
# 2. Install the chosen agent + point it at this project
# ---------------------------------------------------------------------------
case "$CHOICE" in
  2)
    AGENT_NAME="Codex CLI"
    bold "Installing Codex CLI..."
    ensure_node
    npm install -g @openai/codex
    cp AGENT.md AGENTS.md          # Codex reads AGENTS.md automatically
    LAUNCH_CMD="codex"
    ;;
  3)
    AGENT_NAME="Antigravity CLI"
    bold "Installing Antigravity CLI..."
    curl -fsSL https://antigravity.google/cli/install.sh | bash
    export PATH="$HOME/.local/bin:$PATH"   # so we can launch it in this same window
    cp AGENT.md AGENTS.md          # Antigravity reads AGENTS.md automatically
    LAUNCH_CMD="agy"
    ;;
  *)
    AGENT_NAME="Claude Code"
    bold "Installing Claude Code..."
    curl -fsSL https://claude.ai/install.sh | bash
    export PATH="$HOME/.local/bin:$PATH"   # so we can launch it in this same window
    cp AGENT.md CLAUDE.md          # Claude Code reads CLAUDE.md automatically
    LAUNCH_CMD="claude"
    ;;
esac

echo
green "✅ $AGENT_NAME is installed and pointed at this project."
echo

# ---------------------------------------------------------------------------
# 3. Launch the agent
# ---------------------------------------------------------------------------
bold "Starting your agent now..."
echo
echo "  • The first time, it will ask you to log in (a browser window may open)."
echo "  • Then it will introduce itself and start asking about your idea."
echo "  • Just answer like you're talking to a person. There are no wrong answers."
echo
echo "If the command below isn't found, simply CLOSE this window, open a new"
echo "terminal in this folder, and type:   $LAUNCH_CMD"
echo
ask "Press Return when you're ready to meet your agent... "
read -r _

# Hand the agent an opening message so IT speaks first and starts the interview,
# instead of waiting at a blank prompt. We use each tool's *interactive* seed syntax
# (never -p/--print, which would answer once and quit).
KICKOFF="I just finished setup and I'm ready to begin. Please start the first-run onboarding now: introduce yourself and ask me your first question, one at a time."

if [ "$LAUNCH_CMD" = "agy" ]; then
  exec "$LAUNCH_CMD" -i "$KICKOFF"     # Antigravity: -i = seed prompt AND stay interactive
else
  exec "$LAUNCH_CMD" "$KICKOFF"        # Claude / Codex: positional prompt stays interactive
fi
