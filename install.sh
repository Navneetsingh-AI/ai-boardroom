#!/bin/bash

set -e

echo ""
echo "  AI Boardroom — Installing..."
echo ""

# Check Claude Code is installed
if ! command -v claude &> /dev/null; then
  echo "  ✗ Claude Code not found."
  echo "    Install it first: https://claude.ai/code"
  exit 1
fi

# Create global commands folder if it doesn't exist
mkdir -p ~/.claude/commands

# Get the directory of this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Copy all command files
cp "$SCRIPT_DIR/.claude/commands/"*.md ~/.claude/commands/

echo "  ✓ 10 commands installed to ~/.claude/commands/"
echo ""
echo "  Open Claude Code from any folder and type / to see:"
echo ""
echo "    /ceo-review      → Full executive review of any decision"
echo "    /gtm-plan        → Go-to-market plan with CFO + CMO + CRO"
echo "    /cfo-analysis    → Financial deep-dive"
echo "    /business-problem → Root cause analysis"
echo "    /weekly-update   → Board-ready weekly update"
echo "    /cfo /cmo /cro /cpo /chro → Direct C-suite access"
echo ""
echo "  AI Boardroom is ready."
echo ""
