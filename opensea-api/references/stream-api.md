# OpenSea Stream API (WebSocket)

## JavaScript/TypeScript client
Use `OpenSeaStreamClient` from `@opensea/sdk/stream` (`@opensea/sdk` 17 or later):

```ts
import { EventType, OpenSeaStreamClient } from "@opensea/sdk/stream"

const client = new OpenSeaStreamClient({ apiKey: "YOUR_API_KEY" })
client.subscribe(
  { collections: ["your-collection-slug"], events: [EventType.ITEM_SOLD] },
  event => console.log(event.seq, event.message),
)
```

Leave out `collections` for every collection and `events` for every event type. The client packs up
to 50 collections onto one socket, sends the keepalive, and after a dropped connection resumes from
about the last 5 minutes without losing events. After a longer outage, `onError` receives a
`StreamGapError`: fetch the missed range from the REST events endpoints, then resubscribe from its
`since`. Shell clients such as `websocat` use the raw WebSocket flow below.

## Endpoint
- Every collection: `wss://stream-api.opensea.io/subscribe`
- One or more collections (up to 50, literal commas): `wss://stream-api.opensea.io/subscribe/<slug>,<slug>`
- Only some event types: add `?events=item_sold,item_listed`
- Resume: add `since=<seq>` to replay the events after that stream ID (about the last 5 minutes)

Offer the `os.v2.jsonl` subprotocol and send the key in the `X-API-KEY` header, e.g.
`websocat -t --protocol os.v2.jsonl -H "X-API-KEY: YOUR_API_KEY" wss://stream-api.opensea.io/subscribe/your-collection-slug`.
Browsers, which cannot set headers, offer the key as a subprotocol entry instead:
`new WebSocket(url, ["os.v2.jsonl", "os.key." + apiKey])`.

Each new socket checks the key against its REST read quota. Put many collections on one socket
rather than opening one socket per collection, and back off with jitter when a connect fails.

## Keepalive
Send any message, such as `{"type":"ping"}`, at least every 30 seconds. The server closes a socket
that sends nothing for 2 minutes. Nothing else is sent to the server: to change what a socket
receives, open a new one with a new URL.

## Messages
One WebSocket message carries one or more JSON records, each ending in a newline. Split on `\n`
and skip the empty string after the last newline. Each record has a `type`:
- `welcome`: the first record, with the subscribed `topic` and the `cursor` where live delivery starts
- `event`: `{"type":"event","event":"item_sold","seq":"<stream ID>","data":{"event_type":...,"payload":{...}}}`
- `ping`: sent every 5 seconds with `cursor`, the stream ID delivered up to; needs no answer
- `gap`: events after `after`, up to and including `to`, could not be replayed

Treat `seq` as opaque and drop any `seq` already handled. A close code from 4400 to 4499 means the
server refused the request (for example a `since` in the future); retrying it won't help.

## Event types
- item_metadata_updated
- item_listed
- item_sold
- item_transferred
- item_received_bid
- item_cancelled
- collection_offer
- trait_offer
- order_invalidate
- order_revalidate

## Notes
- The stream is WebSocket, not HTTP, so curl cannot read it.
- Use `scripts/stream/opensea-stream-collection.sh <slug[,slug...]|*> [event_type,...]` (prefers websocat).
- Stream API v1 (the Phoenix protocol at `/socket/websocket`) retires on February 18, 2027.
