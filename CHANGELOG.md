# @opensea/skill

## 2.42.39

### Patch Changes

- Move the Stream API reference and `opensea-stream-collection.sh` to Stream API v2 (`/subscribe`, `os.v2.jsonl`, `X-API-KEY` header). The script now takes up to 50 slugs and an optional event filter. Stream API v1 retires on February 18, 2027.

## 2.42.38

### Patch Changes

- Add a shell wrapper and reference for collection best listings.

## 2.42.37

### Patch Changes

- Use the shared API helper for offer creation actions and document offer query, submission, and transaction-data requirements.

## 2.42.36

### Patch Changes

- Document collection editing, signed image uploads, and analytics filters. Reject extra positional arguments in the collection holders and floor history scripts.

## 2.42.35

### Patch Changes

- Route listing and offer fulfillment through the shared API helper, accept full cross-chain fulfillment JSON requests, and clarify unsigned actions, quoted gas, and asset transfer requests.

## 2.42.34

### Patch Changes

- Safely encode drop deploy bodies, request paths, and calendar filters. Send account favorites and collections chain filters as repeated query parameters and skip blank pack rip categories.

## 2.42.33

### Patch Changes

- Keep API credentials out of curl command-line arguments in the shared shell helpers.

## 2.42.32

### Patch Changes

- Document decimal token units for collection sweep prices and warn that the per-item filter is not a cross-currency spend limit.

## 2.42.31

### Patch Changes

- Encode collection order script paths and query values and expose maker and private-listing filters.

## 2.42.30

### Patch Changes

- Add a shell script for order duration limits.

## 2.42.29

### Patch Changes

- Restore node-free collection read scripts and expose offer depth and volume history options.

## 2.42.28

### Patch Changes

- Update NFT offer scripts to the public API, retire the old NFT listing endpoint, and add best-order filters. The NFT offers script now requires a collection slug instead of a chain.

## 2.42.27

### Patch Changes

- Allow selecting the order protocol in the lookup script and safely encode order paths.

## 2.42.26

### Patch Changes

- Repair fulfillment scripts, expose request options, validate action quantities, and safely encode cross-chain payment tokens.

## 2.42.25

### Patch Changes

- Document that batch token lookup omits tokens not found by the API.

## 2.42.24

### Patch Changes

- Add a token details lookup script.

## 2.42.23

### Patch Changes

- Document the wallet-link nonce command and signing requirements.

## 2.42.22

### Patch Changes

- Add account pack rip history guidance and script.

## 2.42.21

### Patch Changes

- Clarify wallet expansion visibility and caching requirements.

## 2.42.20

### Patch Changes

- Encode token and account path segments and liquidity pool query values safely in read scripts.

## 2.42.19

### Patch Changes

- Add a trait-floor script and REST endpoint reference; preserve collection script slugs and query values.

## 2.42.18

### Patch Changes

- Correct account offer and listing filter serialization.
- Encode account read script path segments and reject empty or dot segments.

## 2.42.17

### Patch Changes

- Encode NFT script paths and owner pagination values.

## 2.42.16

### Patch Changes

- Add a token activity statistics script.

## 2.42.15

### Patch Changes

- Add an NFT collection lookup command reference and script.

## 2.42.14

### Patch Changes

- Document stage and price safeguards for drop mint commands.

## 2.42.13

### Patch Changes

- Document agent relationship confirmation and revocation by account ID.

## 2.42.12

### Patch Changes

- Preserve quoted and escaped collection slugs in the batch script.

## 2.42.11

### Patch Changes

- Document profile commands and distinguish public shelf reads from authenticated writes.

## 2.42.10

### Patch Changes

- Document how to request unsigned multi-asset swap transactions.

## 2.42.9

### Patch Changes

- Document verified tool usage reporting.

## 2.42.8

### Patch Changes

- Document contract and payment token lookups in the API reference.

## 2.42.7

### Patch Changes

- Document search filters, defaults, and limits in the REST reference.

## 2.42.6

### Patch Changes

- Support multiple event types and collection event filters in examples and scripts.

## 2.42.5

### Patch Changes

- Document token API query parameters, commands, and examples, add an account token activity script, and preserve reserved characters in token script cursors and timestamps.

## 2.42.4

### Patch Changes

- Document drop editor and allowlist operations in the API reference.

## 2.42.3

### Patch Changes

- Document collection ranking filters and examples in the REST reference, and encode ranking script query values so cursors round-trip correctly.

## 2.42.2

### Patch Changes

- Add chain filtering to the portfolio script, NFT position query coverage, and safe account query encoding.

## 2.42.1

### Patch Changes

- Add order duration selection bounds to the REST endpoint reference.

## 2.42.0

### Minor Changes

- Document NFT metadata, validation and group-search commands and add a shell wrapper for the metadata endpoint.

## 2.41.2

### Patch Changes

- Document the `codes` array on REST error bodies: the generic and request-shape codes in `opensea-api`'s REST reference, order creation rejection codes in `opensea-marketplace`, and that the CLI prints `codes` on stderr.
- Document `opensea orders duration-limits` in `opensea-marketplace`, for checking the allowed expiration range before creating a listing or offer; requires the CLI release adding the command.

## 2.41.1

### Patch Changes

- Stream API reference: send the API key in the `X-API-KEY` header (or an `os.key.<key>` WebSocket subprotocol entry in browsers) instead of the `token` URL parameter.

## 2.41.0

### Minor Changes

- Document recent public pack pulls and API key information; requires the CLI release adding these commands.
- Make the hosted MCP server a first-class setup path: the router and `opensea-api` say to use connected MCP tools first, with MCP key renewal steps.
- Document the MCP `get_listings`, `get_offers` and `get_order` tools, plus `get_nft_holders`, `get_pack_pulls`, `get_token_groups` and the new `get_collections` and `get_items` includes; and `get_token_price_history`, `get_token_pnl`, the `get_tokens` and `get_profile` includes, and `get_activity` token activity.

## 2.40.1

### Patch Changes

- Document the MCP tools for NFT positions, profile picture wearers, signals, and the trader leaderboard, including the wallet authentication required for NFT positions and signal management.

## 2.40.0

### Minor Changes

- Document CLI commands the skill never mentioned: trait floors, PFP wearers and top PFP collections, NFT metadata validation, collection group facets, token activity stats and account token activity in `opensea-api`; collection rarity settings, logo and banner uploads and visibility, and the drop draft, prereveal, item and allowlist commands in `creators.md`; and linking, unlinking and hiding wallets in `social-and-agents.md`.
- `write:posts` is a public scope now, so the signals note no longer says `opensea auth scopes` hides it or that browser OAuth rejects it.
- Document `--contract-address` on `opensea listings best-for-nft`, `opensea offers best-for-nft` and `opensea offers by-nft`, for collections that span several contracts.
- Document `--after`/`--before` on the per-target event commands, `accounts portfolio --chains`, `nfts list-by-account --collection`, `nfts refresh --ignore-cache`, `drops mint --skip-balance-check`, the creator fee enforcement `--allow-eip7702-transfers` and `--allow-smart-wallet-transfers` flags, and `swaps quote --transaction-format serialized_v1`.
- The flags in the last two items need the next @opensea/cli release.

## 2.39.0

### Minor Changes

- `opensea-swaps` documents only `--slippage-bps`; the percentage-point `--slippage` is gone from the CLI. Requires the @opensea/cli major release that removes it.

## 2.38.0

### Minor Changes

- Document the `collection` filter on account events (`opensea events by-account --collection <slug>`) and the `marketplace` field on sale events. The CLI flag requires the @opensea/cli release that adds `--collection`.

## 2.37.0

### Minor Changes

- TypeScript samples use viem instead of ethers: authentication signs in with a viem account through `@opensea/sdk/viem`, and the marketplace skill builds the SDK from the wallet adapter's viem bridge plus a public client. They need @opensea/sdk 15 and @opensea/wallet-adapters 2.1.0. `engines.node` is now `>=22.0.0`.

## 2.36.0

### Minor Changes

- Document `opensea swaps --slippage-bps` and steer agents away from the deprecated percentage-point `--slippage`. Requires the @opensea/cli release that adds `--slippage-bps`.

## 2.35.0

### Minor Changes

- Document single-transaction swap quotes, serialized Solana transactions for external signing, and raw route amounts and OpenSea fee-transfer metadata. The CLI quote options require @opensea/cli 5.4.0.

## 2.34.0

### Minor Changes

- Document opt-in volume history and catalog identities after backend deployment, including history bucket semantics and unrestricted public catalog gating.

## 2.33.0

### Minor Changes

- Document existing collection NFT filters, collection depth, public wallet expansion, and collection P&L, including indexed-filter and public-wallet limits.

## 2.32.0

### Minor Changes

- `opensea-api` documents `--token-id` on `opensea drops mint` and `cross-chain-mint` for ERC-1155 drops, and `mints_remaining` on `opensea drops eligibility`.

## 2.31.1

### Patch Changes

- `opensea-wallet/references/wallet-setup.md` describes the private-key adapter as it works: it signs EIP-1559 transactions locally and broadcasts them with `eth_sendRawTransaction`, so it works with public RPCs such as `https://mainnet.base.org`. `PRIVATE_KEY` is the only required variable; `RPC_URL` is needed to send, and `WALLET_ADDRESS` is optional and never changes who signs. `.env.example` matches.
- `opensea-swap.sh` no longer requires `WALLET_ADDRESS`.

## 2.31.0

### Minor Changes

- `opensea-marketplace` uses the CLI's new `--dry-run` and `--send` on the order action commands: run `--dry-run`, show the user the summary and plan digest, then `--send --yes --expect-plan <digest>` only after they approve. The manual EIP-712 and transaction steps move to `references/marketplace-api.md` under "Running steps yourself". Requires `@opensea/cli` 4.1.0.
- `opensea-swaps` saves the approved quote with `opensea swaps quote --out quote.json` and executes exactly that quote with `opensea swaps execute --quote quote.json`, which refuses an expired, edited or other-wallet quote. Requires `@opensea/cli` 4.1.0.
- `opensea-api` Setup caches a key with `opensea auth request-key --save --if-missing` instead of exporting `OPENSEA_API_KEY`, and the CLI and every skill script fall back to the cached key in `~/.opensea/api_key`. The scripts reference says the CLI never exports its wallet token: use `opensea api request` for wallet-scoped endpoints, and set `OPENSEA_AUTH_TOKEN` only from a token obtained outside the CLI.
- The MCP reference lists `view_social_graph`, `manage_social_graph`, `list_saved_tools`, `save_tool` and `unsave_tool`, which the server now serves.
- ClawHub shows the skill as "OpenSea Skill".

## 2.30.0

### Minor Changes

- Rewrite every sub-skill in a shorter, CLI-first style. `opensea-api/SKILL.md` drops from 913 to 120 lines; drops and collection pages, signals and agent accounts, the MCP server, and the script index move to `opensea-api/references/`.
- `opensea-marketplace` runs writes through the order action endpoints or `@opensea/sdk` with a `@opensea/wallet-adapters` signer, and requires confirming the trade with the user before signing. `references/seaport.md` is removed; `references/marketplace-api.md` keeps the manual request shapes and EIP-712 signing, and no longer says the order POST builds an unsigned order.
- `opensea-swaps` documents quote, `--dry-run`, confirm, then execute, and that `execute` re-quotes so `--slippage` bounds the executed terms. `references/token-swaps.md` is removed.
- The MCP reference lists only tools the server serves. `get_wallet_tools`, the social graph and saved-tool/toolkit tools are dropped; `get_agent_relationships` and `manage_agent_account` are added; copied parameter tables are replaced by the server's own schemas.
- `opensea-wallet` lists every provider env var, including `TURNKEY_RPC_URL`, `PRIVY_AUTH_SIGNING_KEY` and `PRIVY_SVM_WALLET_ID`.
- `opensea-tool-sdk` tool discovery parameters match the API: `limit` 1-200, `cursor`, plus `source`, `collection` and `include_details`.
- `opensea-get.sh` and `opensea-post.sh` send `OPENSEA_AUTH_TOKEN` as a bearer token when set, so wallet-scoped scripts such as `opensea-account-favorites.sh` work. `opensea-swap.sh` leaves wallet provider detection to the CLI.
- The README gives the real ClawHub slug: `clawhub install opensea-marketplace`.
- The public repository no longer receives the monorepo's TypeScript and Biome root configs.

## 2.29.0

### Minor Changes

- `opensea-tool-sdk` documents `paidFetch`'s `idempotencyKey` in `references/x402.md`: a retried purchase with the same key settles at most once, because the EIP-3009 nonce is derived from the key, and it requires `allowedAssets` pinned to one USDC contract on its own network.

## 2.28.0

### Minor Changes

- `opensea-api` documents OpenSea signals: `opensea signals get`, `list`, `create` and `delete`, and the matching `/api/v2/signals` endpoints in `references/rest-api.md`. Posting and deleting need the `write:posts` scope, which is in preview, so the docs sign in with `--private-key`.

## 2.27.1

### Patch Changes

- Correct the NFT metadata refresh, account event and drop eligibility paths in the REST API reference. List the general events endpoint and supported REST event filters, and direct order invalidation/revalidation monitoring to the Stream API. Clarify endpoint-specific pagination, timestamp formats and token amount units.

## 2.27.0

### Minor Changes

- `opensea-api` documents the new CLI flags that close API parity gaps: `tokens trending`/`top` `--sort-by`/`--sort-direction`, `listings all`/`best`/`best-for-nft` `--include-private-listings`, `nfts list-by-collection --has-agent-binding`, numeric-range and multi-trait `offers traits`, and `tools list`/`search` `--source`, `--collection`, `--include-details`. `references/rest-api.md` lists the matching query params.
- `opensea-api` no longer documents `POST /api/v2/drops/{slug}/items/media/save` or the CLI's `save-item-media`. The API removed the endpoint (ProjectOpenSea/os2-core#67914). Save a drop's items with `save-item-media-batch`, or `upload-items` for a folder.

## 2.26.2

### Patch Changes

- `opensea-wallet` and `opensea-tool-sdk` list `bankr` among the `--wallet-provider` values, which the CLI and tool-sdk already accept. The `opensea-resolve-key.sh` usage comment and the paths in `docs/policy-administration.md` no longer name the internal `packages/skill/` prefix, which does not exist in this repository.

## 2.26.1

### Patch Changes

- Document how to clear collection page content in `opensea-api`: an empty `preview_media`, `sections` or section `media` list, `{}` for a hero slot, `modules: {}` for the overview, and `""` for description, website, Telegram, banner and logo. Note that a cleared logo falls back to the contract image and that `GET /collections/{slug}` can trail a modify, while `get-metadata` reads fresh.

## 2.26.0

### Minor Changes

- Document collection page management in `opensea-api`: `opensea collections get-metadata`, `upload-page-media`, `set-pricing-currency`, `creator-fee-enforcement`, `set-creator-fee-enforcement` and `refresh`, `opensea drops items`, and the `metadata`, `media/{placement}`, `pricing_currency`, `creator_fee_enforcement`, `refresh` and `drops/{slug}/items` endpoints.

## 2.25.0

### Minor Changes

- Document the drop item upload batch flow in `opensea-api`: `opensea drops upload-items`, which uploads a folder under one upload batch id and saves it by filename, `save-item-media-batch`, and the `items/media`, `items/media/save-batch` and deprecated `items/media/save` endpoints.

## 2.24.0

### Minor Changes

- Document the drop publish flow in `opensea-api`: `opensea drops publish` and `unpublish` (with `--send`), `upload-metadata-ipfs --wait`, `metadata-ipfs-status`, `create-manifest-upload` and `upload-file`, and the endpoints behind them.

## 2.23.1

### Patch Changes

- Correct the `WalletStateAttestationPredicate` entry in `opensea-tool-sdk/references/known-predicates.md`: the reference implementation's `hasAccess` takes the issuer's compact JWT as `data`, and a check costs about 130,000 gas.

## 2.23.0

### Minor Changes

- Document endpoint-bound predicate authentication and the optional shared replay guard for single-use identity authorizations.

## 2.22.0

### Minor Changes

- Add a `.grok-plugin/plugin.json` manifest and `.mcp.json` so plugin marketplaces (xAI Grok Build) can index the five sub-skills and the hosted OpenSea MCP server.

## 2.21.2

### Patch Changes

- Pin the public release actions, include the MIT license text, and clarify credential and token-address examples so security scanners distinguish runtime values from embedded secrets.

## 2.21.1

### Patch Changes

- Clarify that offer-action creation requires a payment token mint or contract address, and document the native SOL address instead of suggesting the `SOL` ticker symbol.

## 2.21.0

### Minor Changes

- b68b01e: Add executable Solana order-action workflows for creating offers, fulfilling listings and offers, and cancelling orders, including exact-byte partial-signature handling, sponsored fee payers, and Jito bundles.

## 2.20.0

### Minor Changes

- Document agent accounts: declaring an account an agent, the two-sided ownership handshake, the new `opensea agent` CLI group, and the `accounts/opensea-agent-relationships.sh` public read. Records that the writes take `write:wallets` while listing your own relationships takes `read:wallets`, so a client running the whole handshake needs both.

## 2.19.2

### Patch Changes

- Document ERC20-denominated listing fulfillment: read prices with the `decimals` field (stablecoins commonly use 6, not 18), and check payment-token balance and conduit allowance (via ConduitController `getConduit`) before submitting.

## 2.19.1

### Patch Changes

- Replace hardcoded supported-chain lists with a pointer to `GET /api/v2/chains`, and relax marketplace script chain validation to a format check so newer chains (e.g. `robinhood`) work.

## 2.19.0

### Minor Changes

- cba26dd: Document cross-chain drop minting, including ordered transaction submission and receipt polling, and add a validated REST helper script.

## 2.18.3

### Patch Changes

- f9a1961: Keep wallet authentication in task routing and reference docs instead of the top-level skill summary.

## 2.18.2

### Patch Changes

- bf5874d: Document account token activity, tool activity, and wallet-authenticated saved-tools commands with canonical cursor parameters and auth-aware fallbacks.
- ac24487: Require explicit private-key login scopes and streamline the wallet-auth guidance for agents.
- 89b0531: Route wallet-auth requests to the `opensea-api` skill.

## 2.18.1

### Patch Changes

- 06e96e1: Clarify that scoped-token management requires a revocable SIWE session, while agents can continue exchanging their PAT for short-lived scoped JWTs autonomously.

## 2.18.0

### Minor Changes

- bbe8f9d: Add a concise agent workflow for wallet-authenticated REST and MCP, including CLI login, scoped-token refresh and revocation, wallet linking, the live OpenAPI document, and the rule that wallet endpoints require both API-key and Bearer credentials.
- d846160: Replace the retired auth-server examples with the current OpenSea API endpoints for SIWE, scoped-token exchange, refresh, revocation, and wallet-link nonces.

## 2.17.1

### Patch Changes

- 4bef9a5: `opensea-api`: update wallet authentication guidance to the canonical eight-scope API registry, remove the deferred `read:rewards` scope, and document scoped endpoint groups.
- ee7cc56: Align the `opensea-tool-sdk` destination with the other rows in the README decision tree.

## 2.17.0

### Minor Changes

- f1db520: `opensea-tool-sdk`: add Robinhood Chain (4663) to the deployed-contracts and known-predicates docs.

## 2.16.0

### Minor Changes

- `opensea-api`: add wallet trading P&L scripts and docs — `opensea-account-pnl.sh` (aggregated realized + unrealized P&L), `opensea-account-closed-positions.sh` (closed/realized positions), and `opensea-account-token-transfers.sh` (token transfers behind a currency position). Documents the matching `accounts pnl`, `accounts closed-positions`, and `accounts token-transfers` CLI commands and REST endpoints.
- `opensea-tool-sdk`: unify the predicate-gating docs on the 402 + X-Payment auth path. SKILL.md and `references/predicate-gating.md` now document the required `operatorAddress` and drop the removed `Authorization: EIP-3009` and SIWE header flows.
- `opensea-tool-sdk`: add Monad (chain 143) to the deployed-contracts and known-predicates docs.

## 2.15.3

### Patch Changes

- d5fc6c0: `opensea-tool-sdk`: document the single-endpoint and origin-binding constraints. SKILL.md now states that a tool serves exactly one endpoint and that the manifest URL and declared endpoint must share the same origin (subdomains count as different origins).

## 2.15.2

### Patch Changes

- 6f7fd26: `opensea-tool-sdk`: document x402 v2 and GET tool calling. SKILL.md and the references now cover the `pay --method` flag, the GET auto-fallback, and the version-correct payment header (`X-PAYMENT` for v1, `PAYMENT-SIGNATURE` for v2).

## 2.15.1

### Patch Changes

- ef12e56: `opensea-tool-sdk`: correct the manifest-hashing guidance. The manifest is hashed as served (ERC-8257 §2, the full JCS document including namespaced extension fields), not the schema-stripped subset. Documents the open schema and the bare-extension-key warning.

## 2.15.0

### Minor Changes

- ef89be8: `opensea-api`: add `references/authentication.md` covering SIWE wallet authentication — getting a token via the SDK (`OpenSeaAuth`) or the CLI `auth` commands (login, status, refresh, revoke, tokens, scopes), available scopes, and manual cURL flows. Document auth scopes in `references/rest-api.md`.
- d4dff85: `opensea-tool-sdk`: update SKILL.md and `references/predicate-gating.md` for the unified 402 + X-Payment flow and the new `paidPredicateGate` (single 402 round trip for combined identity + payment). Remove the `--auth eip3009` flag from `pay` command docs.

## 2.14.0

### Minor Changes

- Remove the ecosystem partner skill suite. Deletes the `ecosystem/` directory (the Alchemy `alchemy-agentic-gateway`, `alchemy-api`, `alchemy-cli`, `alchemy-mcp` skills plus the template, `CONTRIBUTING.md`, and `sync.config.json`), the references-only sync bot (`scripts/sync-ecosystem.ts` + `.github/workflows/sync-ecosystem.yml` and the root `sync-ecosystem` package script), and all ecosystem references from `SKILL.md`, `README.md`, and `AGENTS.md`.

## 2.13.0

### Minor Changes

- 1185694: `opensea-api`: document the `opensea tools` CLI commands (`list`, `search`, `get`), the `client.tools` SDK methods, and the `search_tools` / `get_tool` / `get_wallet_tools` MCP tools for the `[Beta]` tool registry (ERC-8257) in SKILL.md.

## 2.12.0

### Minor Changes

- 61682fb: `opensea-tool-sdk` and `opensea-api`: document the list tools endpoint (`GET /api/v2/tools`, with `sort_by` and `type` filter) in the tool discovery sections and `references/rest-api.md`.

## 2.11.0

### Minor Changes

- af0d079: `opensea-tool-sdk`: document tool discovery endpoints (registry lookup and listing) in SKILL.md.
- f45c170: `opensea-api`: document the tools search endpoint.
- 73170a2: `opensea-tool-sdk`: migrate SIWE references to EIP-3009 across SKILL.md and `references/predicate-gating.md`, reflecting the predicate-gate and CLI auth switch.
- 1ce2300: `opensea-tool-sdk`: document `ERC20BalancePredicate` for token-balance-gated tool access, the `--erc20-gate` register helper, and canonical predicate addresses in `references/known-predicates.md`.
- f1636af: `opensea-tool-sdk`: document tool registry deployment on Shape and Abstract, plus Shape/Abstract chain support in the CLI.

## 2.10.0

### Minor Changes

- 8fa9fb5: `opensea-api`: add `tokens/opensea-token-holders.sh` and `tokens/opensea-token-liquidity-pools.sh` shell scripts wrapping the new `GET /api/v2/chain/{chain}/token/{address}/holders` and `/liquidity-pools` endpoints. Update `SKILL.md` (Investigation Scripts) and `references/rest-api.md` (Tokens) accordingly.

## 2.9.0

### Minor Changes

- 27a89da: `opensea-tool-sdk`: document canonical `SubscriptionPredicate` deployment on Ethereum mainnet + Base (`0xCBe0cd9B1d99d95Baa9c58f2767246C52e461f25`). `SubscriptionPredicateClient` constructor no longer requires `predicateAddress` — it defaults to the canonical multi-tenant deployment, matching the ERC721 / ERC1155 owner predicates. Self-hosted deployments are still supported by passing `predicateAddress` explicitly.
- 427e093: `opensea-tool-sdk`: update SKILL.md and `references/known-predicates.md` for the v0.2 registry redeploy on Ethereum mainnet + Base. New canonical addresses for `ToolRegistry`, `ERC721OwnerPredicate`, and `ERC1155OwnerPredicate`.
- 773adcd: `opensea-api`: document 3 new opensea-mcp tools.

## 2.8.0

### Minor Changes

- 0031a87: Add **Alchemy ecosystem skill suite** under `ecosystem/` — four curated, non-overlapping partner skills (`alchemy-agentic-gateway`, `alchemy-api`, `alchemy-cli`, `alchemy-mcp`) sourced from `alchemyplatform/skills`. Each routes back to first-party OpenSea skills for NFT marketplace, listings/offers, ERC20 swaps, wallet setup, and tool-sdk needs. Provenance is stamped per skill in `.upstream.json`.

  Adds a **references-only sync action** (`scripts/sync-ecosystem.ts` + `.github/workflows/sync-ecosystem.yml` in the monorepo) that runs Mondays 06:00 UTC. The bot clones each declared upstream, mirrors only `references/` and `rules/` (default + per-skill `dirs` override), applies declared string rewrites, refreshes `.upstream.json`, and opens a PR for human review. `SKILL.md`, `LICENSE.txt`, and `agents/` stay human-curated.

  Security hardening on the bot: file-type allowlist (`.md` only), diff-aware content scanner that flags newly-introduced ETH addresses, prompt-injection phrases, base64 blobs, and PEM private-key markers (rendered into the PR body), optional `pinned_sha` to disable HEAD tracking, and a pre-sync check that aborts loud (rather than wiping local content) if any declared upstream `from` path goes missing.

  Documents the bot in `ecosystem/CONTRIBUTING.md` so future partners know how to opt their `references/` directory in.

## 2.7.0

### Minor Changes

- _Phase 2 PR_: Add 22 new shell scripts wrapping the api-types 0.4.0 endpoints (Tokens/NFTs/Collections batch lookups, Listings actions, Drops deploy + receipt, Assets transfer, Collection offer aggregates / holders / floor prices, Token price history / OHLCV / activity, NFT owners / analytics, Account portfolio / portfolio history / offers / offers_received / listings / favorites / collections).
- **Breaking** — Scripts under `opensea-api/scripts/` reorganized into per-domain subdirectories (`accounts/`, `auth/`, `collections/`, `nfts/`, `tokens/`, `listings/`, `offers/`, `orders/`, `events/`, `drops/`, `assets/`, `stream/`). The shared utilities `opensea-get.sh`, `opensea-post.sh`, and `_response-markers.sh` remain at the scripts root. Any agent prompt or doc that hardcoded a flat path (e.g. `opensea-collection.sh`) needs to update to the new path (`collections/opensea-collection.sh`). `SKILL.md` and `references/rest-api.md` updated.

## 2.6.0

### Minor Changes

- 94dbf08: Refresh API references for the os2-core#40171 / #40190 sync.

  - `opensea-api/references/rest-api.md`: endpoint tables refreshed — removed deleted GET rows for `/orders/{chain}/seaport/{listings,offers}`, added `?maker=` annotations on the `/all` endpoints, added new rows for `listings/sweep`, per-NFT offers (`/offers/collection/{slug}/nfts/{token_id}`), `swap/execute`, and `transactions/receipt`.
  - `opensea-marketplace/references/marketplace-api.md`: replaced the "Get listings/offers for specific NFT" sections (which curled the removed endpoints) with the slug-based replacements (`/listings/collection/{slug}/nfts/{token_id}/best`, `/offers/collection/{slug}/nfts/{token_id}`).

  Also picks up `feat(skill): auto-publish to ClawHub on release [OS2-31827]` (#112) — adds a `clawhub-publish.yml` workflow to `packages/skill/.github/workflows/` that auto-publishes on release.

## 2.5.0

### Minor Changes

- 9ecf704: Provider-aware wallet hardening for Privy, Turnkey, Fireblocks, and Bankr.

  - `opensea-wallet/SKILL.md`: new "Security model" section documenting per-tx caps (provider-enforced), aggregate caps (universally not native — wallet float is the answer), and policy mutation (requires separately-held credential per provider).
  - `opensea-wallet/references/wallet-setup.md`: hardening is now part of the happy path for all four providers — Privy authorization-key registration, Turnkey non-root signer-only API user, Fireblocks `Signer`-role keys, Bankr key scope flags.
  - `opensea-wallet/references/wallet-policies.md`: stripped the `PUT /policy` curl; sharpened the TEE-cannot-be-bypassed claim (it's narrower than it sounds — TEE protects against signing through an applied policy, not against the same env credentials rewriting the policy first).
  - New `opensea-wallet/references/wallet-funding.md`: hot/cold wallet float pattern, the universal answer for aggregate caps.
  - New top-level `docs/policy-administration.md` (outside any individual skill mount path): user-only mutation recipes for all four providers, including a Node script for `PATCH /v1/wallets/{id}` with auth signature.

## 2.4.0

### Minor Changes

- 28dda97: Restructure skills into modular Agent Skills format. The monolithic `packages/skill/` is split into five focused skills following the Agent Skills spec (agentskills.io): `opensea-api`, `opensea-marketplace`, `opensea-swaps`, `opensea-wallet`, and `opensea-tool-sdk`. Each skill has its own SKILL.md with frontmatter, scope contracts, and handoff routing. Adds `ecosystem/` directory with CONTRIBUTING.md and partner onboarding scaffolding, and a root `skills/README.md` with a decision tree and routing table for skill selection.

## 2.3.0

### Minor Changes

- fc44d9f: feat: add cross-chain fulfillment script

  New `opensea-cross-chain-fulfill.sh` script for buying NFTs using tokens from a different chain (e.g., USDC on Base → ETH mainnet NFT). Supports same-chain different-token purchases and sweeping up to 50 listings in a single request, with input validation for fulfiller, protocol address, listing chain, recipient, and order hashes. SKILL.md updated with the cross-chain buying workflow and a marketplace-actions table entry.

## 2.2.3

### Patch Changes

- 4a76bc1: Document server-side trait filtering on the three collection-scoped endpoints (NFTs, best listings, events). Adds a "Server-side trait filtering" section with usage examples for the CLI and SDK plus the empty-result and >1000-match server behaviors agents need to know about.
