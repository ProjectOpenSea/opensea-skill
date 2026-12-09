# OpenSea MCP server

Hosted at `https://mcp.opensea.io/mcp` (streamable HTTP).

```json
{
  "mcpServers": {
    "opensea": {
      "url": "https://mcp.opensea.io/mcp",
      "headers": { "X-API-KEY": "<OPENSEA_API_KEY>" }
    }
  }
}
```

- Without a key the server lists only `get_instant_api_key`. Call it, save the key as described in the skill's Setup section, then reconnect with the header.
- Wallet-scoped tools also need `Authorization: Bearer <wallet JWT>`, or an OAuth 2.1 client signed in through `https://auth.opensea.io`. See [authentication.md](authentication.md). Keep both values in the client's secret store, not committed config.
- Each tool publishes its own input schema. Read it from `tools/list` instead of guessing parameters.

## Tools

| Area | Tools |
|---|---|
| Search | `search` (all types), `search_collections`, `search_items`, `search_tokens`, `search_tools`, `fetch` (full entity by id) |
| Collections | `get_collections` (includes `traits`, `trait_floors`, `offer_aggregates`, `top_holders`, `depth`), `get_nft_holders` (collection holders or one NFT's owners), `get_collection_stats`, `get_collection_floor_prices`, `get_trending_collections`, `get_top_collections` |
| NFTs and activity | `get_items` (include `sale_history`), `get_activity`, `get_pfp_wearers`, `get_pack_pulls` |
| Listings, offers and orders | `get_listings`, `get_offers`, `get_order` (each list takes a `scope`: collection, trait, item or account) |
| Tokens | `get_tokens` (includes `activity_stats`, `holders`, `liquidity_pools`), `get_token_price_history` (price or OHLCV), `get_token_groups`, `get_trending_tokens`, `get_top_tokens`, `get_token_swap_quote`, `get_trader_leaderboard` |
| Signals | `get_signals` (read public posts) |
| Wallets and accounts | `get_profile` (include `portfolio`), `get_token_pnl` (token P&L and closed positions), `account_lookup`, `get_nft_balances`, `get_token_balances`, `get_account_collections` |
| Drops | `get_upcoming_drops`, `get_drop_details`, `get_mint_action`, `deploy_seadrop_contract`, `get_deploy_receipt` |
| Tool registry | `search_tools`, `get_tool` |
| Utility | `get_chains`, `get_instant_api_key` |

`get_collections`, `get_items` and `get_tokens` accept a free-text `query` that resolves to one canonical entity, with `disambiguation` set to `first_verified` (default), `first` or `error`. Use them for a single known entity and `search_*` to browse candidates.

Transaction tools (`get_mint_action`, `deploy_seadrop_contract`, `get_token_swap_quote`) return unsigned transaction data. Sign and submit it with a wallet from `opensea-wallet`.

## Wallet-scoped tools

The server takes the wallet from the verified JWT and enforces the scope. Never pass a wallet address in place of authentication.

| Scope | Tool |
|---|---|
| Wallet JWT (no specific scope) | `get_nft_positions` |
| `read:eligibility` | `check_drop_eligibility` |
| `read:favorites` | `get_favorites` |
| `read:social` | `view_social_graph` |
| `read:tools` | `list_saved_tools` |
| `read:wallets` | `get_agent_relationships` |
| `write:favorites` | `manage_watchlist` |
| `write:orders` | `cancel_orders` |
| `write:posts` | `manage_signals` (create or delete a post) |
| `write:drops` | `manage_drops` |
| `write:collections` | `manage_collections` |
| `write:profile` | `manage_profile` |
| `write:social` | `manage_social_graph` |
| `write:tools` | `save_tool`, `unsave_tool` |
| `write:wallets` | `manage_wallets`, `manage_agent_account` |

`view_social_graph` and `manage_social_graph` cover following and watching profiles. `list_saved_tools`, `save_tool` and `unsave_tool` take the `registry_chain`, `registry_addr` and `tool_id` that `search_tools` and `get_tool` return. The CLI equivalents are in [social-and-agents.md](social-and-agents.md).

`Wallet identity required` means the `Authorization` header is missing, holds an API key or PAT instead of a JWT, or the JWT expired. A scope error means log in again with that scope; an unchanged retry will fail the same way.
