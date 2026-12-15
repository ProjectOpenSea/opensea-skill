# Signals, social, agent accounts and saved tools

All writes here need a wallet JWT (see [authentication.md](authentication.md)). Reads of public data need only the API key.

## Signals

Public posts about one subject: a currency (`--chain` and `--contract`), an NFT (add `--token-id`: decimal on EVM, mint address on Solana), or a collection (`--collection`).

| Task | Command |
|---|---|
| List signals, newest first | `opensea signals list (--chain <c> --contract <addr> [--token-id <id>] \| --collection <slug>) [--limit <n>] [--next <cursor>]` |
| Get one | `opensea signals get <signal_id>` |
| Post | `opensea signals create --text <text> (<subject flags>) [--author-address <addr>]` |
| Delete your own | `opensea signals delete <signal_id>` |

- Posting and deleting need `write:posts`, for example `opensea login --private-key --scopes write:posts`.
- A page can be empty while `next` is set. Keep paging until `next` is null.
- IDs are opaque `sig_v1_...` strings. Pass them back unchanged.
- `create` is not idempotent. A retry after an unknown outcome can post twice once the per-subject cooldown passes; a post inside the cooldown returns 422. Signals cannot be edited.

## Follows, watches and watchlists

| Task | Command | Scope |
|---|---|---|
| Followers, following, relationship | `opensea accounts followers <who>`, `following <who>`, `relationship <who>` | `read:social` |
| Follow, unfollow, watch, unwatch | `opensea accounts follow <who>`, `unfollow`, `watch`, `unwatch` | `write:social` |
| Favorites and token watchlists | `opensea accounts favorites <addr>`, `token-watchlist`, `perpetual-watchlist` | `read:favorites` |
| Add to or remove from the watchlist | `opensea accounts watchlist-add --body <path>`, `watchlist-remove --body <path>` | `write:favorites` |
| Public shelves | `opensea profile shelves <address>` | API key only |
| Profile, username, PFP, shelves | `opensea profile settings --body <path>`, `claim-username <name>`, `upload-image --body <path>`, `set-nft-pfp <contract> <token-id> <chain>`, `clear-nft-pfp`, `create-shelf --body <path>`, `reorder-shelves --body <path>`, `update-shelf <id> --body <path>`, `delete-shelf <id>` | `write:profile` |

JSON body files use API field names. `upload-image` returns a presigned upload context; it does not upload image bytes.

## Agent accounts

Declare that an account is an agent and record who owns it. Ownership is a relationship both sides confirm. It is a self-reported declaration: it grants the counterparty no ability to act, creates no sub-account, and OpenSea does not verify it. An agent has zero or one confirmed owner. Either side can revoke at any time. Only confirmed relationships are public.

| Task | Command |
|---|---|
| Declare or withdraw | `opensea agent declare`, `opensea agent withdraw` |
| Propose, confirm, revoke | `opensea agent propose <addr> --role AGENT\|OWNER`, `confirm ...`, `revoke ...` |
| Your relationships, including pending | `opensea agent list` |
| Someone's public profile (API key only) | `opensea agent profile <address_or_username>` |

For `confirm` and `revoke`, use `--account-id <id>` instead of an identifier to target an account directly; confirmation prefers the account ID over an address.

```bash
# Agent side
opensea login --private-key --scopes read:wallets,write:wallets
opensea agent declare
opensea agent propose 0xOWNER --role AGENT
opensea agent list            # PENDING_OWNER until the owner confirms

# Owner side: confirm, or propose the mirror image, which confirms it
opensea agent confirm 0xAGENT --role OWNER
```

- `--role` is your side: `--role AGENT` means you are the agent and the counterparty owns you. Your own account comes from the token.
- Writes need `write:wallets`; `agent list` needs `read:wallets`. Missing either returns 403.
- `declare` and `withdraw` return `changed`, `propose` and `confirm` return `created`, `revoke` returns `removed`. Each is false for a no-op, so a retry is distinguishable from a real change.

## Linked wallets

| Task | Command | Scope |
|---|---|---|
| Get a nonce and statement for manual SIWX wallet linking | `opensea auth wallet-link-nonce` | `write:wallets` |
| Link the signing wallet to an account | `opensea auth link-wallet [--chain-arch EVM\|SVM\|BITCOIN] [--chain-id <id>]` | `write:wallets` |
| Unlink a wallet | `opensea auth unlink-wallet <wallet>` | `write:wallets` |
| Hide or show a wallet's public account linkage | `opensea accounts make-private <wallet>`, `make-public <wallet>` | `write:wallets` |

- The link nonce is single-use, expires after ten minutes, and is bound to the authenticated account. Sign the returned nonce and statement verbatim; sign-in nonces are not wallet-link nonces.
- `link-wallet` signs a SIWX message with `OPENSEA_PRIVATE_KEY`, or the configured wallet provider when that is unset, and links that wallet to the account of the token in `--auth-token` or `OPENSEA_AUTH_TOKEN`.
- `make-private` also hides the wallet's agent ownership relationships; `make-public` lets eligible ones show again.

## Saved tools [Beta]

| Task | Command | Scope |
|---|---|---|
| List saved tools | `opensea tools saved list [--toolkit-name <name>]` | `read:tools` |
| Save or remove a tool | `opensea tools saved save <chain_id> <registry> <tool_id> [--toolkit-name <name>]`, `remove ...` | `write:tools` |

Finding tools to save is in [`opensea-tool-sdk`](../../opensea-tool-sdk/SKILL.md#tool-discovery-beta).
