const [kind, ...parts] = process.argv.slice(2)
if (parts.some(part => part === "" || part === "." || part === "..")) {
  console.error("Invalid NFT path segment")
  process.exit(1)
}
const [chain, contract, token] = parts.map(encodeURIComponent)
const base = `/api/v2/chain/${chain}/contract/${contract}/nfts/${token}`
const paths = {
  nft: base,
  metadata: `/api/v2/metadata/${chain}/${contract}/${token}`,
  analytics: `${base}/analytics`,
  owners: `${base}/owners`,
}
if (!(kind in paths)) process.exit(1)
process.stdout.write(paths[kind])
