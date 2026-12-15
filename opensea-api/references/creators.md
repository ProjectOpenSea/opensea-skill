# Drops and collection pages

Creator operations. Writes need a wallet JWT (see [authentication.md](authentication.md)): `write:drops` for drops, `write:collections` from a collection editor for pages.

## Drops

| Task | Command |
|---|---|
| List drops | `opensea drops list [--type featured\|upcoming\|recently_minted] [--chains <c>]` |
| Drop details and stages | `opensea drops get <slug>` |
| Check the logged-in wallet's eligibility and per-stage `mints_remaining` | `opensea drops eligibility <slug>` (`read:eligibility`) |
| Build a mint transaction (`--token-id` for ERC-1155) | `opensea drops mint <slug> --minter <addr> [--quantity <n>] [--token-id <id>] [--expected-stage-uuid <uuid>] [--max-mint-price <wei>] [--skip-balance-check]` |
| Build cross-chain mint transactions | `opensea drops cross-chain-mint <slug> --payer <addr> --minter <addr> --payment-chain <c> --payment-token <addr> [--quantity <n>] [--token-id <id>] [--expected-stage-uuid <uuid>] [--max-mint-price <wei>]` |
| Deploy a SeaDrop contract, then wait for its collection | `opensea drops deploy --chain <c> --name <n> --symbol <s> --drop-type <t> --token-type <t> --sender <addr> [--send]`, `opensea drops deploy-receipt <chain> <tx_hash> --wait` |
| List a drop's saved items | `opensea drops items <slug>` |
| Upload a folder of item media and save it as the items | `opensea drops upload-items <slug> <dir> [--manifest <path>] [--concurrency <n>]` |
| Save an upload batch by filename | `opensea drops save-item-media-batch <slug> (--body <path> \| --upload-batch-id <uuid> --dir <path>)` |
| Upload media and metadata to IPFS | `opensea drops upload-metadata-ipfs <slug> [--wait] [--wait-timeout <s>]` |
| Check IPFS progress | `opensea drops metadata-ipfs-status <slug> <workflow-execution-id>` |
| Request a manifest CSV upload, then upload a file | `opensea drops create-manifest-upload <slug>`, `opensea drops upload-file --context <path\|-> --file <path> [--index <n>]` |
| Save stage and settings edits to the draft (ERC-721 SeaDrop) | `opensea drops save-edits <slug> --body <path>` |
| Set the prereveal placeholder | `opensea drops save-prereveal-item <slug> --body <path>` |
| Update one item's metadata | `opensea drops update-item <slug> <token_id> --body <path>` |
| Add or replace an item on an ERC-1155 self-mint drop | `opensea drops save-item <slug> --body <path>`, `update-self-mint-item <slug> <token_id> --body <path>` |
| Upload and validate an allowlist CSV | `opensea drops create-allowlist-upload <slug>`, then `upload-file`, then `validate-allowlist <slug> --body <path>` |
| Publish or unpublish (owner wallet) | `opensea drops publish <slug> [--send]`, `unpublish <slug> [--send]` |

Notes:

- `upload-items` replaces the drop's items. It uploads 50 files per request under one batch id, then saves by filename (natural order without a manifest).
- `upload-file` takes one upload context. For the array `create-item-media-upload` returns, pass `--index <n>`.
- `upload-metadata-ipfs --wait` exits 1 when the upload fails, is not found, or outlasts `--wait-timeout`.
- `save-edits` and `save-prereveal-item` change only the draft; publish to put them onchain. `save-edits` replaces the entire stage set: include every stage to retain and reuse its UUID exactly as returned by the API, because omitted stages are deleted from the draft. `update-item` returns the updated item and no transaction; on a revealed ERC-721 drop it also regenerates the IPFS metadata, which needs a publish too.
- `save-item` and `update-self-mint-item` return a ready-to-sign transaction that the contract owner sends. Each self-mint item is its own token id; there are no stages or public mint. On a self-mint drop use `update-self-mint-item`, not `update-item`, which saves the metadata but leaves the contract pointing at the old one. `save-item` is not idempotent: a retry creates another item.
- An allowlist CSV has one EVM address per line, optionally followed by a mint limit and a native-currency price. Pass the `upload-file` token to `validate-allowlist` as `{"allowlist_file_token": ...}`. It saves nothing and returns the token for a `signed_presale` stage's `allowlist_file_token` in `save-edits`; a bad file returns 400 with the line numbers.
- `publish --send` signs with the configured wallet (see `opensea-wallet`) and refuses a wallet that is not the contract owner, since the transaction would revert.
- Both mint commands can require the intended stage with `--expected-stage-uuid` and cap the total mint price with `--max-mint-price` in the drop chain's native-token wei, excluding gas and cross-chain fees. A violated condition returns 409.
- For a cross-chain mint, submit every returned transaction in order, save `receipt_request` exactly as received, then poll `opensea transactions receipt --request receipt-request.json` until `SUCCESS` or `FAILED`.

## Collection pages

| Task | Command |
|---|---|
| Read the saved page and its preview URL | `opensea collections get-metadata <slug>` |
| Update the page | `opensea collections update-metadata <slug> --body <path>` |
| Edit description, links, banner, logo | `opensea collections modify <slug> --body <path>` |
| Upload a page image or MP4 and get its token | `opensea collections upload-page-media <slug> <placement> --content-type <mime> [--file <path>]` |
| Price secondary sales in USDG or the native currency | `opensea collections set-pricing-currency <slug> --stablecoin <true\|false>` |
| Read creator fee enforcement (API key only) | `opensea collections creator-fee-enforcement <slug>` |
| Turn enforcement on or off (owner wallet) | `opensea collections set-creator-fee-enforcement <slug> --enabled <true\|false> [--allow-eip7702-transfers <true\|false>] [--allow-smart-wallet-transfers <true\|false>] [--send]` |
| Refresh metadata from the contract | `opensea collections refresh <slug>` |
| Request a logo or banner upload | `opensea collections upload-image <slug> <profile_picture\|banner_image> --content-type <mime>` |
| Hide or show the collection (owner only) | `opensea collections set-visibility <slug> --hidden <true\|false>` |
| Read rarity settings and where each comes from | `opensea collections rarity-settings <slug>` |
| Change how a trait, or the trait count, scores | `opensea collections set-rarity-setting <slug> --mode <frequency\|exclude\|higher_is_rarer> (--trait-type <name> \| --trait-count)` |
| Go back to the contract's setting or default scoring | `opensea collections revert-rarity-setting <slug> (--trait-type <name> \| --trait-count)` |

`modify` and `update-metadata` take JSON files with snake_case API fields. `modify` changes only the fields you send. Category changes are handled by OpenSea support; X and Discord are verified connections in Creator Studio, not editable links in this request.

`get-metadata` returns the page in the `update-metadata` body shape. An omitted top-level field keeps what is saved. To keep a saved image or video, send its URL back as the token; a `mux_video` has no URL, so leave its field out. Pass an upload token as `{"image": {"token": ...}}` or `{"video": {"token": ...}}`. An unresolved media token rejects the entire update.

Placements: `hero_desktop`, `hero_mobile`, `about_preview`, `about_section`, `overview`, `overview_background`, `team`.

To clear, send it empty:

| Clear | Send |
|---|---|
| Preview media | `"about": {"preview_media": []}` |
| All about sections | `"about": {"sections": []}` |
| One section's image | the section with its `id` and `"media": []` |
| A hero slot | `"hero": {"desktop_hero_media": {}}` |
| Every overview module | `"overview": {"modules": {}}` (sending `overview` replaces every module) |
| Description, website, Telegram, banner, logo | `""` in `collections modify` |

`upload-image` returns an upload context; upload the bytes with `opensea drops upload-file` and pass the token as `logo_image_token` (for `profile_picture`) or `banner_image_token` in `collections modify`. Use the exact MIME type of the bytes and preserve all signed form fields. Treat the upload URL and fields as short-lived credentials; do not log or share them. The image is stored as uploaded, without cropping. `set-visibility --hidden true` fails with 400 when more than one wallet holds the collection's tokens. Rarity reads and writes need `write:collections` from the owner or an editor; a setting made on OpenSea wins over the contract's `contractURI` for that trait, and ranks recompute in the background.

A cleared logo falls back to the contract image. `GET /collections/{slug}` can trail a `modify` by a minute or more; read page content back with `get-metadata`, which is fresh. `set-creator-fee-enforcement --send` signs every returned transaction in order and refuses a wallet that is not the contract owner. On a Limit Break V5 validator, `--allow-eip7702-transfers true` adds the policy update that lets EIP-7702 wallets (embedded wallets, MetaMask Smart Accounts) send the NFTs directly; `--allow-smart-wallet-transfers true` opens direct sends to any contract wallet, including NFT AMM pools that skip creator earnings, so confirm that with the owner first.
