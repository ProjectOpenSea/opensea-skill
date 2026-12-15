# OpenSea REST API reference

## Base URL and authentication

```
Base URL: https://api.opensea.io
OpenAPI spec: https://api.opensea.io/api/v2/openapi.json
API key header: x-api-key: $OPENSEA_API_KEY
Bearer token header: Authorization: Bearer <token>  (wallet-authenticated endpoints only)
```

The auth flow and scopes are in [authentication.md](authentication.md).

## Pagination

Parameters vary by endpoint:
- `limit`: page size; the default and maximum vary by endpoint.
- `next` or `cursor`: the cursor from the previous response, sent as whichever parameter that endpoint documents.
- `after`: a cursor for profile offers and listings, but Unix seconds for events. Event `before` is also Unix seconds.

The tool activity endpoint uses `offset` rather than a cursor.

## Pack pulls and API key information

`GET /api/v2/packs/pulls` returns recent public pulls. Optional query parameters are `window` (`day`, `week`, `month`, `all`), `pack_id` (1–64 characters), repeatable `category` (at most 10), `limit` (1–24, default 24), and `cursor`. Follow the response's `next` using `cursor`, keeping all filters unchanged across pages.

```bash
opensea nfts pack-pulls --window week --category cards --limit 10
opensea auth key-info
```

`GET /api/v2/auth/keys/info` requires the API key and reports configured read, write and fulfillment rates and optional expiration; it does not return the key.

## Supported chains

The chain list changes as chains launch. `GET /api/v2/chains` returns the current identifiers, native symbols and swap support:

```bash
opensea-get.sh "/api/v2/chains"
```

## Search

`GET /api/v2/search` takes required `query` and optional `chains`, `asset_types` and `limit` (default 20, maximum 50). Asset types are `collection`, `nft`, `token` and `account`; the default is collection and token. The CLI accepts comma-separated filters:

```bash
opensea search "bored ape" --types collection,nft --chains ethereum --limit 10
```

## Indexed discovery and analytics

Use the existing commands with optional filters and expansions:

```bash
opensea nfts list-by-collection boredapeyachtclub --is-listed true --price-min 1 --sort-by price --sort-direction asc
opensea nfts list-by-collection COLLECTION --numeric-traits '[{"traitType":"Level","min":1,"max":10}]' --limit 100
opensea collections stats boredapeyachtclub --volume-timeframe seven_days
opensea collections offer-aggregates boredapeyachtclub --include-depth --limit 10 --sort-direction desc
opensea collections holders boredapeyachtclub --owned-by ADDRESS
opensea collections floor-prices boredapeyachtclub --timeframe seven_days --resolution 30
opensea nfts list-by-group trading_cards --include-catalog
opensea accounts get ADDRESS --include wallets
```

Collection NFTs accept listing status, listing-price bounds in payment-token units (no conversion), rarity-rank bounds, and price, rarity, or creation-date sorting. Numeric trait ranges require complete indexed trait data; unsupported collections return 400. Use a page size of at most 100 with numeric ranges. Keep filters and ordering unchanged while following a cursor; restart pagination when they change.

Volume history supports `one_hour`, `one_day`, `seven_days`, `thirty_days`, and `one_year`. Buckets are oldest first: `time` is numeric Unix seconds, `usd` is a decimal string, and `native` carries the native-currency amount. Missing buckets are omitted, and the current bucket can be incomplete. Offer depth is a capped collection snapshot independent of offer pagination and sorting: cumulative quantities from up to 50 lowest listing price buckets and 50 highest offer price buckets, priced in the named payment token. It is not the full order book.

Catalog identities are optional. Even with `includeCatalog` or `--include-catalog`, the response omits them before unrestricted public launch or when no identity is available. Opting in does not bypass a lab or grant membership. Account `wallets` expansion returns public registered wallets and preserves the requested address or username. Private and watched wallets are never returned. The field is omitted by default and may be empty when requested. Do not cache expanded responses because wallet visibility can change.

The existing account collections response includes cost basis, P&L, coverage, known-basis quantity, and valuation method. Monetary values are decimal strings, unknown values remain null, and P&L percentage is a fraction. SDK responses use camelCase, for example `costBasisUsd`; REST and CLI JSON use `cost_basis_usd`.

## Endpoints

### Collections

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/collections/{slug}` | GET | Single collection details |
| `/api/v2/collections/{slug}/stats` | GET | Collection statistics (floor, volume) |
| `/api/v2/traits/{slug}/floors` | GET | Floors for listed text trait values, grouped by payment currency; numeric traits are excluded. Example: `opensea collections trait-floors doodles-official` |
| `/api/v2/collections` | GET | List multiple collections |
| `/api/v2/collections/trending` | GET | Trending collections by sales activity (`timeframe`, `chains`, `category`, `limit`, `cursor`). Example: `opensea collections trending --timeframe one_day --chains ethereum,base --limit 20` |
| `/api/v2/collections/top` | GET | Top collections by volume/sales/floor (`sort_by`, `chains`, `category`, `limit`, `cursor`). Example: `opensea collections top --sort-by one_day_volume --limit 50` |
| `/api/v2/collections/batch` | POST | Fetch multiple collections by slug. Example: `opensea collections batch --slugs mfers,doodles-official` or pass a JSON request file with `--body`. |
| `/api/v2/collections/{slug}/offer_aggregates` | GET | `offer_aggregates` grouped by price; accepts `limit`, `cursor`, `sort_direction`, `include_depth` (default `false`) |
| `/api/v2/collections/{slug}/holders` | GET | `holders` ranked by quantity; accepts `limit`, `cursor`, `sort_direction`, `owned_by` (owner address) |
| `/api/v2/collections/{slug}/floor_prices` | GET | `floor_prices` time series; accepts `timeframe` (default `one_day`) and `resolution` (number of points) |
| `/api/v2/collections/{slug}` | PATCH | Changes only supplied settings (requires `write:collections`) |
| `/api/v2/collections/{slug}/visibility` | PATCH | `{"hidden": true}` or `{"hidden": false}` (requires the owner wallet with `write:collections`) |
| `/api/v2/collections/{slug}/images/{image_type}` | POST | Signed upload context for `profile_picture` or `banner_image`; required `content_type` query parameter, no body (requires `write:collections`) |
| `/api/v2/collections/{slug}/metadata` | GET | Saved page (hero, about, overview) in the PATCH body shape, with a preview URL (requires `write:collections`, collection editor) |
| `/api/v2/collections/{slug}/metadata` | PATCH | Update the page; omitted fields keep what is saved, `overview` replaces every module (requires `write:collections`) |
| `/api/v2/collections/{slug}/media/{placement}` | POST | Upload context for a page image or MP4 video; pass the token in the metadata PATCH (requires `write:collections`) |
| `/api/v2/collections/{slug}/pricing_currency` | POST | Price secondary sales in the chain's USD stablecoin or native currency (requires `write:collections`) |
| `/api/v2/collections/{slug}/creator_fee_enforcement` | GET | Whether creator fees are enforced onchain and whether the contract supports it |
| `/api/v2/collections/{slug}/creator_fee_enforcement` | POST | Build the transactions that turn enforcement on or off; send them from each one's `from` (requires `write:collections`) |
| `/api/v2/collections/{slug}/refresh` | POST | Queue a collection metadata refresh from the contract (requires `write:collections`) |

These analytics reads need an API key but no wallet token. Offer aggregates and holders default to 20 rows (maximum 100) and descending sort. Pass the response's `next` as `cursor` (`--next` in the CLI). For scoped writes and the signed image upload sequence, see [Collection pages](creators.md#collection-pages).

### NFTs

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/chain/{chain}/contract/{contract}/nfts/{token_id}` | GET | Single NFT details |
| `/api/v2/chain/{chain}/contract/{address}/nfts/{identifier}/collection` | GET | NFT's collection, including for multi-contract collections. Example: `opensea nfts collection ethereum CONTRACT TOKEN_ID` or `scripts/nfts/opensea-nft-collection.sh ethereum CONTRACT TOKEN_ID` |
| `/api/v2/metadata/{chain}/{contractAddress}/{tokenId}` | GET | Detailed NFT metadata. Example: `opensea nfts metadata ethereum CONTRACT TOKEN_ID` |
| `/api/v2/collection/{slug}/nfts` | GET | NFTs by collection (`traits`, `has_agent_binding`, `limit`, `next`) |
| `/api/v2/chain/{chain}/account/{address}/nfts` | GET | NFTs by wallet |
| `/api/v2/chain/{chain}/contract/{contract}/nfts` | GET | NFTs by contract |
| `/api/v2/chain/{chain}/contract/{address}` | GET | Contract details. Example: `opensea nfts contract ethereum 0xContractAddress` |
| `/api/v2/chain/{chain}/payment_token/{address}` | GET | Payment token details and prices. Example: `opensea tokens payment-token ethereum 0xTokenAddress` |
| `/api/v2/chain/{chain}/contract/{address}/nfts/{identifier}/refresh` | POST | Refresh NFT metadata; optional `ignoreCachedItemUrls` |
| `/api/v2/chain/{chain}/contract/{address}/nfts/{identifier}/validate-metadata` | POST | Validate metadata; optional `ignoreCachedItemUrls`. Example: `opensea nfts validate-metadata ethereum CONTRACT TOKEN_ID` |
| `/api/v2/nfts/group/{group}` | GET | Search group NFTs with attribute filters, `limit` and `next`. Example: `opensea nfts list-by-group trading_cards --grader PSA` |
| `/api/v2/nfts/group/{group}/facets` | GET | Count attribute facets. Example: `opensea nfts group-facets trading_cards --facet-type grader` |
| `/api/v2/nfts/batch` | POST | Fetch multiple NFTs in one request |
| `/api/v2/packs/pulls` | GET | Recent public pack pulls with optional filters and cursor |
| `/api/v2/chain/{chain}/contract/{contract}/nfts/{token_id}/owners` | GET | Owners of an NFT (paginated for ERC-1155s) |
| `/api/v2/chain/{chain}/contract/{contract}/nfts/{token_id}/analytics` | GET | Historical sale points for an NFT |

### Listings

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/listings/collection/{slug}/all` | GET | All listings for collection (filter by `?maker=`) |
| `/api/v2/listings/collection/{slug}/best` | GET | Best listings for a collection; accepts `traits`, `limit`, `next`, and `include_private_listings` |
| `/api/v2/listings/collection/{slug}/nfts/{token_id}/best` | GET | Best listing for NFT; accepts `contract_address` and `include_private_listings` (default false). |
| `/api/v2/orders/{chain}/seaport/listings` | POST | Create new listing |
| `/api/v2/listings/fulfillment_data` | POST | Get buy transaction data |
| `/api/v2/listings/fulfillment/actions` | POST | Build ordered listing fulfillment steps |
| `/api/v2/listings/cross_chain_fulfillment_data` | POST | Build ordered transactions for one or more listings with a specified payment token |
| `/api/v2/listings/sweep` | POST | Bulk-buy items from a collection |
| `/api/v2/listings/actions` | POST | Ordered approval + sign actions to create listings |

For collection best listings, use `scripts/listings/opensea-best-listings-collection.sh <slug> [limit] [next] [traits_json] [include_private_listings]`. For example: `scripts/listings/opensea-best-listings-collection.sh mfers 20 '' '[{"traitType":"Background","value":"Red"}]' false`. Limits are 1–200; use the returned `next` for the next page. Trait filters are AND-combined.

For a sweep paid in the listing currency, send `max_price_per_item` as a positive decimal string in token units (`"0.05"` for 0.05 ETH, not wei). It filters per-item listing prices, not total spend. If the funding token or chain differs, verify the quoted payment and fees before signing rather than relying on this field as a funding-token cap.

### Offers

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/offers/collection/{slug}/all` | GET | All offers for collection (filter by `?maker=`) |
| `/api/v2/offers/collection/{slug}` | GET | Collection-wide offers only (`limit`, `next`) |
| `/api/v2/offers/collection/{slug}/traits` | GET | Trait offers (`mode`, `type`, `value`, `float_value`, `int_value`, `min_value`, `max_value`, `traits`, `limit`, `next`). `?mode=NUMERIC` lists every numeric trait offer without a trait filter. `traits` is a JSON array of `{ "traitType": "…", "value": "…" }`. |
| `/api/v2/offers/collection/{slug}/nfts/{identifier}` | GET | All offers for one NFT (`limit`, `next`, `contract_address`) |
| `/api/v2/offers/collection/{slug}/nfts/{identifier}/best` | GET | Best offer for one NFT; accepts `contract_address`. |
| `/api/v2/orders/{chain}/{protocol}/offers` | POST | Submit a signed Seaport item offer; use `seaport` for `protocol`. |
| `/api/v2/offers` | POST | Submit a signed collection or trait offer with `criteria`, `protocol_address`, and `protocol_data`. |
| `/api/v2/offers/actions` | POST | Build unsigned offer creation steps for EVM or Solana. |
| `/api/v2/offers/fulfillment_data` | POST | Get sell transaction data |
| `/api/v2/offers/fulfillment/actions` | POST | Build ordered offer fulfillment steps |

### Orders

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/orders/duration_limits` | GET | Selection bounds and presets in seconds for the required `order_type`: `item_offer`, `collection_offer`, `trait_offer`, or `listing`. Order creation applies its own checks. Example: `opensea orders duration-limits item_offer` |
| `/api/v2/orders/chain/{chain}/protocol/{protocol}/{hash}` | GET | Get order by hash |
| `/api/v2/orders/chain/{chain}/protocol/{protocol}/{hash}/cancel` | POST | Cancel order (requires `write:orders` scope + Bearer token for authenticated cancel) |

### Events

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/events` | GET | Recent marketplace events. Example: `opensea events list --event-type sale,transfer` |
| `/api/v2/events/collection/{slug}` | GET | Events by collection, with optional JSON `traits` filters. Example: `opensea events by-collection doodles-official --event-type sale,transfer` |
| `/api/v2/events/chain/{chain}/contract/{contract}/nfts/{token_id}` | GET | Events by NFT. Example: `opensea events by-nft ethereum CONTRACT TOKEN_ID` |
| `/api/v2/events/accounts/{address}` | GET | Events by account |

### Drops

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/drops` | GET | List drops (featured, upcoming, recently_minted) |
| `/api/v2/drops/{slug}` | GET | Detailed drop info with stages and supply |
| `/api/v2/drops/{slug}` | POST | Save drop settings and stages (requires `write:drops`) |
| `/api/v2/drops/{slug}/allowlist` | POST | Request an allowlist upload context (requires `write:drops`) |
| `/api/v2/drops/{slug}/allowlist/validate` | POST | Validate an uploaded allowlist token (requires `write:drops`) |
| `/api/v2/drops/{slug}/prereveal-item` | POST | Save the prereveal item (requires `write:drops`) |
| `/api/v2/drops/{slug}/items` | POST | Create a self-mint item (requires `write:drops`) |
| `/api/v2/drops/{slug}/items/{token_id}` | PUT | Replace a self-mint item (requires `write:drops`) |
| `/api/v2/drops/{slug}/items/{token_id}` | PATCH | Update a drop item (requires `write:drops`) |
| `/api/v2/drops/{slug}/items` | GET | A drop's saved items, a draft's included (requires `write:drops`, collection editor) |
| `/api/v2/drops/{slug}/mint` | POST | Build mint transaction data |
| `/api/v2/drops/{slug}/cross_chain_mint` | POST | Build ordered transactions to pay on one chain and mint on another |
| `/api/v2/drops/{slug}/eligibility` | GET | Check drop eligibility (requires `read:eligibility` scope + Bearer token) |
| `/api/v2/drops/deploy` | POST | Build deploy-contract transaction for a new drop |
| `/api/v2/drops/deploy/{chain}/{tx_hash}/receipt` | GET | Receipt for a previously submitted deploy transaction |
| `/api/v2/drops/{slug}/publish` | POST | Build the publish transaction; send it from the returned `from` (requires `write:drops`, contract owner) |
| `/api/v2/drops/{slug}/unpublish` | POST | Build the unpublish transaction (same rules as publish) |
| `/api/v2/drops/{slug}/metadata/ipfs` | POST | Start uploading item media and metadata to IPFS; returns `workflow_execution_id` (requires `write:drops`) |
| `/api/v2/drops/{slug}/metadata/ipfs/{workflow_execution_id}` | GET | IPFS upload progress: `running`, `completed`, `failed` or `not_found` (requires `write:drops`) |
| `/api/v2/drops/{slug}/items/manifest` | POST | Upload context for the metadata manifest CSV (requires `write:drops`) |
| `/api/v2/drops/{slug}/items/media` | POST | Upload contexts for up to 50 item media files; pass one `upload_batch_id` on every request for a set (requires `write:drops`) |
| `/api/v2/drops/{slug}/items/media/save-batch` | POST | Save an upload batch as the drop's items by filename, up to 15,000 (requires `write:drops`) |

For creator operations, authenticate with `write:drops` and pass the request body as JSON, for example `opensea drops validate-allowlist my-drop --body allowlist.json`. To check your own mint eligibility, authenticate with `read:eligibility` and run `opensea drops eligibility my-drop`.

### Accounts

Pack rip history requires `read:packs` and an address belonging to the authenticated account. Use at most 10 categories and a limit of 1–50 (default 50). Keep filters unchanged across pages.

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/accounts/{address}` | GET | Account profile |
| `/api/v2/accounts/resolve/{identifier}` | GET | Resolve ENS name, username, or address |
| `/api/v2/account/{address}/portfolio` | GET | Portfolio stats (net worth, P&L); optional `timeframe` and `chains` filters |
| `/api/v2/account/{address}/portfolio/history` | GET | Portfolio net-worth history |
| `/api/v2/account/{address}/offers` | GET | Active offers made by an account |
| `/api/v2/account/{address}/offers_received` | GET | Offers received by an account |
| `/api/v2/account/{address}/listings` | GET | Active listings for an account |
| `/api/v2/account/{address}/favorites` | GET | Items favorited by an account (requires `read:favorites` scope + Bearer token) |
| `/api/v2/account/{address}/collections` | GET | Collections owned by an account |
| `/api/v2/account/{address}/pnl` | GET | Aggregated trading P&L (realized + unrealized) for a wallet |
| `/api/v2/account/{address}/pack_rips` | GET | Pack rip history for an owned wallet; requires `read:packs` |
| `/api/v2/account/{address}/nft_positions` | GET | Open or closed NFT positions from verified collections (wallet identity required) |
| `/api/v2/account/{address}/pnl/closed-positions` | GET | Closed (realized) trading positions for a wallet |
| `/api/v2/account/{address}/pnl/token-transfers` | GET | Token transfers contributing to a wallet's position in a currency (requires `contract_address` + `chain`) |
| `/api/v2/accounts/{address_or_username}/agent-relationships` | GET | Public agent ownership relationships for a profile (API key only) |

Portfolio `timeframe` accepts `HOUR`, `DAY`, `WEEK`, or `MONTH`; the stats endpoint also accepts comma-separated `chains`. Closed positions accept `sort_by`, `limit`, and `next`. Token transfers require `contract_address` and `chain` and accept `limit` and `next`.

```bash
opensea accounts portfolio 0x123 --timeframe DAY --chains ethereum,base
opensea accounts portfolio-history 0x123 --timeframe WEEK
opensea accounts pnl 0x123
opensea accounts closed-positions 0x123 --limit 20
opensea accounts token-transfers 0x123 --contract-address 0x456 --chain ethereum --limit 20
```

NFT positions need an API key and a wallet identity token. You can request
another wallet's public onchain history. Responses use `Cache-Control: no-store`.
The `state` filter accepts `OPEN` or `CLOSED`; pass repeated `chains`, `sort_by`
(`RECENT`, `OLDEST`, `HIGHEST_PNL`, or `LOWEST_PNL`), `limit` (1–100), and
`cursor` for pagination. For example:

```bash
opensea accounts pack-rips 0x123 --category cards,art --outcome sold_back --limit 50
opensea accounts nft-positions 0x123 --state OPEN --chains ethereum,base --sort-by RECENT --limit 10
```

The API filters and sorts the 1,000 most recently opened episodes in the
requested state. `limit` caps returned rows. Processing cost depends on a
wallet's inventory. Keep unknown cost basis and valuation as null. Follow
`next` only while present.

### Agent accounts

An agent is an account, not a flag on a wallet. Ownership is a relationship
between two accounts that both sides confirm. It is a declaration only:
naming an account as your agent grants it no ability to act for you. It is
self-reported and OpenSea does not verify it. An agent has zero or one
confirmed owner.

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/accounts/agent` | PUT | Declare the authenticated account an agent (`write:wallets`) |
| `/api/v2/accounts/agent` | DELETE | Withdraw the agent declaration (`write:wallets`) |
| `/api/v2/accounts/agent-relationships` | POST | Propose a relationship (`write:wallets`) |
| `/api/v2/accounts/agent-relationships/confirm` | POST | Confirm a proposal made to you (`write:wallets`) |
| `/api/v2/accounts/agent-relationships` | DELETE | Withdraw a proposal or revoke a confirmed relationship (`write:wallets`) |
| `/api/v2/accounts/agent-relationships` | GET | List your own relationships, including pending (`read:wallets`) |

The writes take `write:wallets` but the list takes `read:wallets`. A client
driving the whole handshake needs both, or the list call returns 403
"Insufficient permissions".

Propose and confirm take `{"counterparty_address": "0x...", "caller_role":
"AGENT"|"OWNER"}`. Your own account is never in the body; it comes from the
token. `caller_role` is the side *you* are on, so `AGENT` means "I am an agent
and this account owns me".

Revoke takes `counterparty_address` and `caller_role` as query parameters
rather than a body, because fetch, OkHttp and urllib all drop DELETE bodies by
default and proxies may strip them.

Proposing a relationship that is already awaiting you confirms it, so a client
that cannot tell who moved first can just propose.

Responses: declare and withdraw return `{"is_agent", "changed"}`, where
`changed` is false if the account already had that status. Propose and confirm
return `{"relation", "created"}`. Revoke returns `{"removed"}`, false when no
such relationship existed. The list returns `{"relationships": [...]}`.

A relationship carries `status` (`PENDING_AGENT`, `PENDING_OWNER` or
`CONFIRMED`), `initiated_by`, `awaiting_confirmation_from` (null once
confirmed), `agent_account_id`, `owner_account_id`, the two wallet addresses,
and `created_at` / `confirmed_at` as Unix timestamps in seconds. `status` is
authoritative; `awaiting_confirmation_from` is derived from it.

Either side may withdraw or revoke at any time, which deletes the
relationship. Only confirmed relationships appear on a public profile.

### Trader rankings

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/traders` | GET | Rank the top 200 public accounts by P&L from OpenSea token trades |

`timeframe` accepts `one_day`, `seven_days` (default), or `thirty_days`. Follow
the returned `next` value using the `cursor` query parameter. Short or empty
pages can still have a cursor when a profile is no longer public.
USD P&L values are decimal strings.

### Tokens

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/tokens/trending` | GET | Trending tokens (`limit`, `chains`, `sort_by`, `sort_direction`, `cursor`). Example: `opensea tokens trending --chains ethereum --limit 10` |
| `/api/v2/tokens/top` | GET | Top tokens (`limit`, `chains`, `sort_by`, `sort_direction`, `cursor`). Example: `opensea tokens top --sort-by market_cap` |
| `/api/v2/token-groups` | GET | Token groups (`limit`, `cursor`). Example: `opensea token-groups list --limit 10` |
| `/api/v2/token-groups/{slug}` | GET | Token group by slug. Example: `opensea token-groups get ethereum` |
| `/api/v2/chain/{chain}/token/{address}` | GET | Token details. Example: `opensea tokens get ethereum ADDRESS` or `scripts/tokens/opensea-token.sh ethereum ADDRESS` |
| `/api/v2/tokens/batch` | POST | Fetch tokens from `{"contracts":[{"chain":"ethereum","address":"0x..."}]}`. Not-found tokens are silently omitted. Example: `opensea tokens batch --body tokens.json` |
| `/api/v2/chain/{chain}/token/{address}/price_history` | GET | Price history (`start_time` required, `end_time`, `bucket_size`). Example: `opensea tokens price-history ethereum ADDRESS --start-time 2024-01-01T00:00:00Z` |
| `/api/v2/chain/{chain}/token/{address}/ohlcv` | GET | OHLCV candles (`start_time` and `bucket_size` required, `end_time`, `fill_time_window`). Example: `opensea tokens ohlcv ethereum ADDRESS --start-time 2024-01-01T00:00:00Z --bucket-size 1h` |
| `/api/v2/chain/{chain}/token/{address}/activity` | GET | Recent swap activity (`limit`, `cursor`). Example: `opensea tokens activity ethereum ADDRESS --limit 20` |
| `/api/v2/chain/{chain}/token/{address}/activity/stats` | GET | Trade count, volume and average size (`windows`). Example: `opensea tokens activity-stats ethereum ADDRESS --windows 1h,24h` or `scripts/tokens/opensea-token-activity-stats.sh ethereum ADDRESS 1h,24h` |
| `/api/v2/chain/{chain}/token/{address}/holders` | GET | Paginated holders and distribution (`limit`, `cursor`). Example: `opensea tokens holders ethereum ADDRESS --limit 20` |
| `/api/v2/chain/{chain}/token/{address}/liquidity-pools` | GET | Liquidity pools (`limit`). Example: `opensea tokens liquidity-pools ethereum ADDRESS --limit 20` |
| `/api/v2/account/{address}/token-activity` | GET | Account token activity (`chains`, `tokens`, `type`, `limit`, `next`). Example: `opensea tokens account-activity ADDRESS --chains ethereum --type swap` |

### Signals

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/signals` | GET | Public signals about one subject, newest first: `chain` + `contract` (currency), plus `token_id` (NFT), or `collection` alone; `limit` 1-100, `cursor`. A page can be empty while `next` is set |
| `/api/v2/signals/{signal_id}` | GET | One public signal; `signal_id` is an opaque `sig_v1_...` string |
| `/api/v2/signals` | POST | Post a signal: `text` (up to 3000 characters), the subject fields, optional `author_address`. Requires the `write:posts` scope; not idempotent; 422 during the cooldown |
| `/api/v2/signals/{signal_id}` | DELETE | Delete your own signal (204). Requires the `write:posts` scope |

### Tools

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/tools` | GET | List registered tools (sort by newest/oldest, filter by `type`, `source`) |
| `/api/v2/tools/search` | GET | Search tools by keyword, tags, creator, access type, `source`, gating `collection`; `include_details=false` for a lighter response |
| `/api/v2/tools/{registry_chain}/{registry_addr}/{tool_id}` | GET | Get a specific registered tool |
| `/api/v2/tools/usage` | POST | Report verified tool usage for metrics; no onchain transaction |

Use `opensea tools report-usage --request usage.json` with a report containing the verification fields. Identify the tool by `tool_endpoint`, or by `tool_chain_id`, `tool_registry_address`, and `tool_onchain_id`. Verification uses `eip3009_authorization` or `x402_settlement`; see the tool SDK's usage tracking reference for producing verified reports.

### Assets

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/assets/transfer` | POST | Build ordered, unsigned transfer and approval steps for NFTs or tokens |

### Swaps and transactions

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/v2/swap/quote` | GET | Get a single-asset swap quote |
| `/api/v2/swap/execute` | POST | Get executable transactions for a multi-asset swap |
| `/api/v2/transactions/receipt` | POST | Transaction status for any type: sweep, swap, fulfillment |

For a multi-asset quote, write a JSON request containing the wallet address and asset arrays. Each asset has a chain, contract, and amount in smallest units; an output amount of `"0"` requests the market rate. For example:

```json
{"address":"0xWALLET","from_assets":[{"chain":"base","contract":"0xINPUT","amount":"1000"}],"to_assets":[{"chain":"base","contract":"0xOUTPUT","amount":"0"}],"slippage_bps":50}
```

Save it as `request.json` and run `opensea swaps multi-asset-quote --request request.json`. The result contains unsigned transactions; inspect them and obtain explicit approval before signing or submitting. See `opensea-swaps` for swap safety guidance.

## Event types

Filter the events endpoints with `event_type`:
- `sale`: NFT sold
- `transfer`: NFT transferred
- `mint`: NFT minted
- `listing`: listing created
- `offer`: offer made
- `trait_offer`: trait offer made
- `collection_offer`: collection offer made

`/api/v2/events/accounts/{address}` also takes `collection` (a collection slug) to return only that collection's events; an unknown slug returns 404.

Sale events include `marketplace`, the venue the sale happened on (`opensea`, `blur`, `magiceden`, `gondi`, and others). It is `null` when the sale has no marketplace attribution.

For order invalidation and revalidation, use the [Stream API](stream-api.md), or check an order's status with the get-order endpoint.

## Rate limits

Every v2 endpoint needs an API key. Limits use a **token bucket**: the key's bucket refills over a fixed window, each request takes one token, and an empty bucket returns `429 Too Many Requests`.

All API keys on one account share a bucket, so extra keys do not raise the limit.

### Default limits (tier 1)

| Operation | Limit |
|-----------|-------|
| Read (GET) | 120 requests/minute |
| Write (POST) | 60 requests/minute |
| Fulfillment | 60 requests/minute |

Higher tiers are available to some users. Apply for an increase in the [OpenSea Developer Portal](https://opensea.io/settings/developer).

### Rate limit response headers

A `429` response includes these headers:

| Header | Description |
|--------|-------------|
| `X-RateLimit-Limit` | Maximum requests allowed in the current time window |
| `X-RateLimit-Window` | Duration of the time window (e.g., `60s`) |
| `X-RateLimit-Remaining` | Requests remaining in the current window |
| `Retry-After` | Seconds to wait before retrying |

## Error codes

| Code | Meaning |
|------|---------|
| 400 | Bad request: check parameters |
| 401 | Unauthorized: missing or invalid API key or Bearer token |
| 403 | Forbidden: valid auth but missing scope |
| 404 | Resource not found |
| 429 | Rate limited |
| 500 | Server error |

Every error body has `errors` (messages) and `codes`, one stable upper-case code per message in the same order. Branch on `codes`; messages can change, and new codes can appear, so treat an unknown one like the generic code for the status. The single `code` field is deprecated.

```json
{"errors": ["Validation error: outbid by at least 5%"], "codes": ["BASIC_ITEM_OFFER_MIN_OUTBID_INCREMENT"]}
```

| Code | Status or cause |
|------|-----------------|
| `VALIDATION_ERROR` | 400, 422 and other 4xx without a specific code |
| `UNAUTHORIZED` | 401 |
| `FORBIDDEN` | 403 |
| `NOT_FOUND` | 404 |
| `CONFLICT` | 409 |
| `RATE_LIMITED` | 429 |
| `TEMPORARILY_UNAVAILABLE` | 503, 504, or an order check that could not run; retry later |
| `INTERNAL_ERROR` | 500 and other 5xx |
| `INVALID_PARAMETER`, `MISSING_PARAMETER`, `MISSING_HEADER` | A query, path or header problem |
| `MALFORMED_REQUEST_BODY`, `UNSUPPORTED_MEDIA_TYPE` | The request body could not be read |
| `PATH_NOT_FOUND` | No such endpoint |
| `INVALID_CURSOR` | A pagination cursor that is malformed or expired |

Swap `route_errors` and 405 bodies use other shapes and have no `codes`.

## Tips

1. Collection endpoints take slugs, not addresses.
2. NFT and account endpoints take chain identifiers.
3. Timestamp formats vary: event `after` and `before` are Unix seconds; token price-history `start_time` and `end_time` are ISO 8601.
4. Token amounts are in base units (wei for ETH); USD prices are not.
5. Parse responses with `jq`, for example `./script.sh | jq '.nft.name'`.
