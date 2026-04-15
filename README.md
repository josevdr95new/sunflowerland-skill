# Sunflower Land Skill

> AI agent skill for fetching live game data from Sunflower Land

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenCode Compatible](https://img.shields.io/badge/OpenCode-Compatible-green)](https://opencode.ai)

## Overview

This skill enables AI agents to answer questions about Sunflower Land by fetching **live** data from authoritative sources:

- **sfl.world** - Game data, prices, stats, tools
- **docs.sunflower-land.com** - Official documentation

## Features

- **Live Data** - Always fetches fresh data, never hardcoded
- **Verified URLs** - All endpoints tested and working
- **Multi-source** - Combines game data + documentation
- **Agent Agnostic** - Works with OpenCode, Claude Code, CrewAI, etc.

## Quick Install

```bash
# Clone or download this repository
git clone https://github.com/your-repo/sfl-skill.git
cd sfl-skill

# Run install script
chmod +x install.sh
./install.sh

# Or manual install
mkdir -p ~/.config/opencode/skills/sunflower-land
cp SKILL.md ~/.config/opencode/skills/sunflower-land/
```

## Usage

### OpenCode

```python
# Load the skill
skill({ name: "sunflower-land" })

# Example: Get prices
# User asks: "What's the price of Pumpkin?"
# Agent fetches: https://sfl.world/api/v1/prices
```

### Claude Code

```bash
@sunflower-land What are the current faction rankings?
```

## Available Data

### Prices & Economy
- Resource prices (API)
- Price trends (Plaza vs Betty)
- Crypto (SFL, POL, Gems)

### Game Systems
- Animals, Auctions, XP
- Chests, Crafting, Cooking
- Deliveries, Fishing
- Flowers, Pets, Land expansion
- Skills, Statistics

### Farm Data
- Farm info by username/ID
- NFT prices and boosts
- Collectibles (SFTs), Wearables, Buds

### Documentation
- Getting started guide
- Farming guide
- Chapter quest info

## File Structure

```
sfl-skill/
├── SKILL.md          # Main skill file (OpenCode format)
├── skill.json        # JSON configuration
├── AGENTS.md         # Agent integration guides
├── install.sh        # Installation script
├── README.md         # This file
└── .gitignore
```

## Supported Agents

| Agent | Status |
|-------|--------|
| OpenCode | ✅ Tested |
| Claude Code | ✅ Tested |
| CrewAI | ✅ Config included |
| LangChain | ✅ Config included |
| AutoGen | ✅ Config included |

## Verification

All URLs are verified and working:

```bash
# Test prices API
curl -s https://sfl.world/api/v1/prices | head -c 200

# Test factions
curl -s https://sfl.world/util/factions | head -c 200
```

## License

MIT License - See [LICENSE](LICENSE) for details.

## Credits

- Game data: [sfl.world](https://sfl.world)
- Documentation: [docs.sunflower-land.com](https://docs.sunflower-land.com)
- Game: [Sunflower Land](https://sunflower-land.com)