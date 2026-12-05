# Tokenmetry Homebrew tap

Install the client and self-hosted server on Apple Silicon Macs.

```sh
brew install herakles-analytics/tap/tokenmetry
brew install herakles-analytics/tap/tokenmetry-server
```

If Homebrew prompts for trust, trust the formula you intend to install
with `brew trust --formula herakles-analytics/tap/tokenmetry` or
`brew trust --formula herakles-analytics/tap/tokenmetry-server`.

Each formula pins a download URL and its SHA-256 digest. For manual
verification, use the signed checksums from the [release](https://github.com/herakles-analytics/tokenmetry/releases)
linked in that formula. The client and server may come from different releases.
The client is Apache-2.0. The self-hosted server is AGPL-3.0-only.
