#!/bin/bash

# Sunflower Land Skill - Installation Script
# Compatible with OpenCode and Claude Code

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Installing Sunflower Land Skill...${NC}"

# Detect OS and determine config directory
if [ "$(uname)" = "Darwin" ]; then
    # macOS
    OPENCODE_DIR="$HOME/.config/opencode/skills"
    CLAUDE_DIR="$HOME/.claude/skills"
elif [ "$(uname)" = "Linux" ]; then
    # Linux
    OPENCODE_DIR="$HOME/.config/opencode/skills"
    CLAUDE_DIR="$HOME/.claude/skills"
elif [ "$(uname)" = "MINGW"* ] || [ "$(uname)" = "MSYS"* ]; then
    # Windows (Git Bash / MSYS)
    OPENCODE_DIR="$HOME/.config/opencode/skills"
    CLAUDE_DIR="$HOME/.claude/skills"
else
    echo -e "${RED}Unsupported OS${NC}"
    exit 1
fi

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_skill() {
    local target_dir="$1"
    local agent_name="$2"
    
    echo -e "Installing for ${agent_name}..."
    
    # Create directory
    mkdir -p "$target_dir/sunflower-land"
    
    # Copy skill file
    cp "$SCRIPT_DIR/SKILL.md" "$target_dir/sunflower-land/SKILL.md"
    
    echo -e "${GREEN}✓ Installed to $target_dir/sunflower-land/${NC}"
}

# Install for OpenCode
if [ -d "$HOME/.config/opencode" ] || [ -d "$HOME/.config" ]; then
    install_skill "$OPENCODE_DIR" "OpenCode"
else
    echo -e "${YELLOW}OpenCode not found, skipping...${NC}"
fi

# Install for Claude Code
if [ -d "$HOME/.claude" ] || mkdir -p "$HOME/.claude" 2>/dev/null; then
    install_skill "$CLAUDE_DIR" "Claude Code"
else
    echo -e "${YELLOW}Claude Code not found, skipping...${NC}"
fi

echo -e "${GREEN}Installation complete!${NC}"
echo ""
echo "Usage:"
echo "  OpenCode: skill({ name: 'sunflower-land' })"
echo "  Claude:   @sunflower-land"
echo ""
echo "Documentation: See README.md"