# Sunflower Land Agent Configuration

This document provides configuration examples for integrating the Sunflower Land skill into various AI agent frameworks.

## OpenCode

### Installation

```bash
# Create global skills directory
mkdir -p ~/.config/opencode/skills/sunflower-land

# Copy the skill file
cp SKILL.md ~/.config/opencode/skills/sunflower-land/SKILL.md
```

### Configuration via opencode.json

```json
{
  "$schema": "https://opencode.ai/config.json",
  "agent": {
    "sunflower-land": {
      "description": "Expert in Sunflower Land game data",
      "mode": "subagent",
      "model": "anthropic/claude-sonnet-4-20250514",
      "tools": {
        "webfetch": true,
        "websearch": true
      }
    }
  },
  "permission": {
    "skill": {
      "sunflower-land": "allow"
    }
  }
}
```

### Usage

```
skill({ name: "sunflower-land" })
```

---

## Claude Code / Claude CLI

### Installation

```bash
mkdir -p ~/.claude/skills/sunflower-land
cp SKILL.md ~/.claude/skills/sunflower-land/SKILL.md
```

### Agent Definition

Create `~/.claude/agents/sunflower-land.md`:

```markdown
---
name: sunflower-land
description: Fetch live game data from sfl.world
tools:
  - webfetch
  - websearch
---

You are a Sunflower Land expert. When users ask about the game:
1. Use webfetch to get live data from sfl.world
2. Fetch game guides from docs.sunflower-land.com when needed
3. Never use hardcoded values - always fetch fresh data
```

---

## CrewAI

```python
from crewai import Agent, Tool
from langchain.tools import WebFetchTool, WebSearchTool

webfetch = Tool(
    name="webfetch",
    func=lambda url: fetch_url(url),
    description="Fetch content from a URL"
)

websearch = Tool(
    name="websearch",
    func=lambda query: search_web(query),
    description="Search the web for information"
)

sunflower_agent = Agent(
    role="Sunflower Land Expert",
    goal="Provide accurate game data from sfl.world",
    backstory="""You are an expert in Sunflower Land.
    
    Key URLs:
    - Prices: https://sfl.world/api/v1/prices
    - Factions: https://sfl.world/util/factions
    - Animals: https://sfl.world/info/animals
    - Auctions: https://sfl.world/info/auctions
    - Crafting: https://sfl.world/info/crafting
    - Cooking: https://sfl.world/info/cooking
    - Fishing: https://sfl.world/info/fishing/info
    - Farm info: https://sfl.world/api/v1.1/land/{farm_id}
    - Docs: https://docs.sunflower-land.com/
    
    Always fetch live data from these URLs.""",
    tools=[webfetch, websearch]
)
```

---

## LangChain / LangGraph

```python
from langchain.agents import Tool

SUNFLOWER_LAND_TOOLS = [
    Tool(
        name="get_prices",
        func=lambda x: fetch_url("https://sfl.world/api/v1/prices"),
        description="Get current resource prices in Sunflower Land"
    ),
    Tool(
        name="get_factions",
        func=lambda x: fetch_url("https://sfl.world/util/factions"),
        description="Get faction information (emblems, marks, rankings)"
    ),
    Tool(
        name="get_animals",
        func=lambda x: fetch_url("https://sfl.world/info/animals"),
        description="Get animal data (chickens, cows, etc.)"
    ),
    Tool(
        name="get_auctions",
        func=lambda x: fetch_url("https://sfl.world/info/auctions"),
        description="Get current auction items"
    ),
    Tool(
        name="get_crafting",
        func=lambda x: fetch_url("https://sfl.world/info/crafting"),
        description="Get crafting recipes and items"
    ),
    Tool(
        name="get_cooking",
        func=lambda x: fetch_url("https://sfl.world/info/cooking"),
        description="Get cooking recipes"
    ),
    Tool(
        name="get_fishing",
        func=lambda x: fetch_url("https://sfl.world/info/fishing/info"),
        description="Get fishing information"
    ),
    Tool(
        name="get_farm_info",
        func=lambda farm_id: fetch_url(f"https://sfl.world/api/v1.1/land/{farm_id}"),
        description="Get farm information by farm ID"
    ),
]

# Use in your agent
agent = Agent(tools=SUNFLOWER_LAND_TOOLS)
```

---

## AutoGen

```python
from autogen import ConversableAgent

sunflower_agent = ConversableAgent(
    name="sunflower_land_expert",
    system_message="""You are a Sunflower Land expert.
    
    Use these URLs to fetch live data:
    - Prices: https://sfl.world/api/v1/prices
    - Factions: https://sfl.world/util/factions
    - Game data: https://sfl.world/info/{category}
    
    Always fetch fresh data, never hardcode values.""",
    llm_config={
        "model": "gpt-4",
        "tools": ["webfetch"]
    }
)
```

---

## Generic JSON Config

```json
{
  "skill": {
    "name": "sunflower-land",
    "description": "Sunflower Land game data fetcher",
    "urls": {
      "prices": "https://sfl.world/api/v1/prices",
      "factions": "https://sfl.world/util/factions",
      "animals": "https://sfl.world/info/animals",
      "auctions": "https://sfl.world/info/auctions",
      "crafting": "https://sfl.world/info/crafting",
      "cooking": "https://sfl.world/info/cooking",
      "fishing": "https://sfl.world/info/fishing/info",
      "farm": "https://sfl.world/api/v1.1/land/{farm_id}",
      "docs": "https://docs.sunflower-land.com/"
    }
  }
}
```

---

## Quick Start

1. Copy `SKILL.md` to your agent's skills directory
2. Configure webfetch/websearch tools
3. The agent will automatically use the mapping

```bash
# Verify installation
cat ~/.config/opencode/skills/sunflower-land/SKILL.md | head -10
```