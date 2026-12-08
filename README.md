<p align="center">
  <a href="https://digitalis.io">
    <img src="https://cdn.prod.website-files.com/68370d67a3c849c28c22f703/68370d67a3c849c28c22f803_digitalis-logo.svg" alt="Digitalis.io" width="200" />
  </a>
</p>

<h1 align="center">cloudflare-dns-tui</h1>
<p align="center">A terminal UI for browsing and managing Cloudflare DNS records.</p>

---

## Overview

`cloudflare-dns-tui` is a keyboard-driven terminal application built with [Bubbletea v2](https://charm.land/bubbletea). It lets you list, create, update, and delete DNS records across all your Cloudflare zones without leaving the terminal.

<p align="center">
  <img src="docs/cloudflare-tui.jpg" alt="cloudflare-dns-tui screenshot" width="800" />
</p>

## Requirements

- Go 1.27.4+ (building from source)
- A [Cloudflare API token](https://dash.cloudflare.com/profile/api-tokens) with `Zone:Read` and `DNS:Edit` permissions

## Quick Start

**Via Homebrew (from source):**

```bash
brew install --build-from-source ./cloudflare-dns-tui.rb
export CLOUDFLARE_API_TOKEN=your_token_here
cloudflare-dns-tui
```

**Via Docker:**

```bash
docker run --rm -it -e CLOUDFLARE_API_TOKEN ghcr.io/digitalis-io/cloudflare-dns-tui:latest
```

Pin a release with `:X.Y.Z` instead of `latest`. See [Container image](#container-image) for all tags.

**Via Go:**

```bash
export CLOUDFLARE_API_TOKEN=your_token_here
go run ./cmd/cloudflare-dns-tui
```

Or build and run:

```bash
make build
export CLOUDFLARE_API_TOKEN=your_token_here
./bin/cloudflare-dns-tui
```

## Usage

| Key | Action |
|-----|--------|
| `↑` / `↓` or `k` / `j` | Navigate records |
| `PgUp` / `PgDn` | Scroll records by one page |
| `←` / `→` or `p` / `n` | Switch zone |
| `z` | Zone picker (when >3 zones) |
| `/` | Filter records |
| `a` | Add new record |
| `e` | Edit selected record |
| `d` | Delete selected record |
| `r` | Reload records |
| `q` / `Ctrl+C` | Quit |

## Configuration

| Variable | Required | Description |
|----------|----------|-------------|
| `CLOUDFLARE_API_TOKEN` | Yes | Cloudflare API token with Zone:Read and DNS:Edit scopes |

## Build

```bash
make build    # compile to ./bin/cloudflare-dns-tui
make test     # unit tests
make lint     # golangci-lint
make fmt      # gofmt -s -w .
docker build -t cloudflare-dns-tui .   # local container image
```

## Container image

Images are published to `ghcr.io/digitalis-io/cloudflare-dns-tui` for `linux/amd64` and `linux/arm64`. They hold a static binary on `gcr.io/distroless/static-debian12:nonroot`, so there is no shell and the process runs as a non-root user.

| Tag | Source | Example |
|-----|--------|---------|
| `latest` | Latest `v*` release tag | `ghcr.io/digitalis-io/cloudflare-dns-tui:latest` |
| `X.Y.Z` | Release tag `vX.Y.Z` | `ghcr.io/digitalis-io/cloudflare-dns-tui:0.2.0` |
| `X.Y` | Latest patch of a minor release | `ghcr.io/digitalis-io/cloudflare-dns-tui:0.2` |
| `edge` | Latest commit on `main` | `ghcr.io/digitalis-io/cloudflare-dns-tui:edge` |
| `sha-<short>` | Any published commit | `ghcr.io/digitalis-io/cloudflare-dns-tui:sha-1a2b3c4` |

The TUI needs a terminal, so always run with `-it`. `TERM` defaults to `xterm-256color`; override with `-e TERM=...` if colours look wrong.

## Release

Tag a commit on `main` with `vX.Y.Z` and push the tag. The `Release` workflow publishes binaries with GoReleaser and the `Docker` workflow pushes the matching image tags.

```bash
git tag -s v0.2.0 -m "v0.2.0"
git push origin v0.2.0
```

## Development

```bash
make help     # list all targets
make cover    # coverage report
make vet      # go vet
make tidy     # go mod tidy
```

---

<p align="center">
  Maintained by <a href="https://digitalis.io">Digitalis.io</a> &mdash;
  <em>We help companies deliver and operate data anywhere</em>
  <br />
  <a href="https://digitalis.io/contact">digitalis.io/contact</a>
</p>
