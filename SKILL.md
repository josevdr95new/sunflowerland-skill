---
name: sunflower-land
description: Fetch live game data from sfl.world and documentation from docs.sunflower-land.com
license: MIT
compatibility: opencode
metadata:
  author: sfl.world
  tags: [sunflower-land, game-data, farming, web3]
---

# Sunflower Land Skill

When a user asks about Sunflower Land game data, use this skill to fetch live information from authoritative sources.

## Data Sources

| Source | Use For |
|--------|---------|
| `sfl.world` | Game data: prices, items, stats, tools |
| `docs.sunflower-land.com` | Game guides, tutorials |

## Instructions

1. **Match the question** to the appropriate URL from the mapping below
2. **Fetch live data** from the URL - never use hardcoded values
3. **Verify URLs** work before returning data
4. **Present clearly** with the information the user needs

---

## URL Mapping

### Prices & Economy
| Question | URL |
|----------|-----|
| Resource price/cost/value | `https://sfl.world/api/v1/prices` |
| Price trends (up/down) | `https://sfl.world/util/prices` |
| Sell at Plaza vs Betty | `https://sfl.world/util/prices` |
| Crypto prices (SFL/POL/Gems) | `https://sfl.world/api/v1.1/exchange` |

### Game Data
| Question | URL |
|----------|-----|
| Faction/emblems/marks | `https://sfl.world/util/factions` |
| Animals (chickens/cows) | `https://sfl.world/info/animals` |
| Auction items | `https://sfl.world/info/auctions` |
| XP/level up | `https://sfl.world/info/bumpkin` |
| Chests/drops/rewards | `https://sfl.world/info/chests` |
| Buildings/costs | `https://sfl.world/info/const` |
| Recipes/cooking | `https://sfl.world/info/cooking` |
| Crafting items | `https://sfl.world/info/crafting` |
| Deliveries/NPC | `https://sfl.world/info/deliveries` |
| Constants/game data | `https://sfl.world/info/const` |

### Fishing
| Question | URL |
|----------|-----|
| Fishing (all) | `https://sfl.world/info/fishing/info` |
| Fishing by type | `https://sfl.world/info/fishing/type` |
| Fishing by season | `https://sfl.world/info/fishing/season` |
| Fishing by bait | `https://sfl.world/info/fishing/bait` |
| Fish prices (last 24h) | `https://sfl.world/info/fishing/last` |
| Fish XP | `https://sfl.world/info/fish-xp` |

### Farm & NFTs
| Question | URL |
|----------|-----|
| Farm info (user/ID) | `https://sfl.world/api/v1/land/info/{type}/{id}` |
| Farm config (by ID) | `https://sfl.world/land/{farm_id}` |
| NFT prices | `https://sfl.world/api/v1/nfts` |
| NFT boosts | `https://sfl.world/nft/boost` |
| Collectibles (SFTs) | `https://sfl.world/nft/land` |
| Wearables | `https://sfl.world/nft/bumpkin` |
| Buds | `https://sfl.world/info/buds` |

### Other Game Systems
| Question | URL |
|----------|-----|
| Flowers/breeding | `https://sfl.world/info/flowers` |
| Pets/feeding | `https://sfl.world/info/pets` |
| Land expansion | `https://sfl.world/info/expansion` |
| Quest/Pete | `https://sfl.world/info/quest` |
| Skills/tree | `https://sfl.world/info/skills` |
| Statistics | `https://sfl.world/info/stat` |
| Top players | `https://sfl.world/top/` |
| Chapter progress | `https://sfl.world/info/chapter` |
| Seasonal event (s13, etc) | `https://sfl.world/nft/s13` |

### Tools
| Tool | URL |
|------|-----|
| P2P trading calculator | `https://sfl.world/util/p2p-calc` |
| Skill trainer | `https://sfl.world/tools/skills/` |
| Resource price history | `https://sfl.world/tools/trade/` |
| Pet feed calculator | `https://sfl.world/tools/pet-feed-calc/` |
| API documentation | `https://sfl.world/util/api` |

### Documentation
| Topic | URL |
|-------|-----|
| About the game | `https://docs.sunflower-land.com/getting-started/about-sunflower-land.md` |
| How to start | `https://docs.sunflower-land.com/getting-started/how-to-start.md` |
| Farming guide | `https://docs.sunflower-land.com/player-guides/farming-guide.md` |
| Chapter quest | `https://docs.sunflower-land.com/player-guides/chapter-quest.md` |
| Crypto & collectibles | `https://docs.sunflower-land.com/getting-started/crypto-and-digital-collectibles.md` |
| Economy/Tokenomics | `https://docs.sunflower-land.com/project/economy-tokenomics.md` |

---

## Notes

- Always fetch fresh data - do not hardcode values
- URLs are verified and working as of the last update
- For seasonal events, use `s13`, `s12`, `s11`, etc. as needed