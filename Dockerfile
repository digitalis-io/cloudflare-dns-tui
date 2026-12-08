# syntax=docker/dockerfile:1

ARG GO_VERSION=1.27.4

FROM --platform=$BUILDPLATFORM golang:${GO_VERSION}-alpine AS build
WORKDIR /src

COPY go.mod go.sum ./
RUN --mount=type=cache,target=/go/pkg/mod go mod download

COPY cmd/ cmd/
COPY internal/ internal/

ARG TARGETOS
ARG TARGETARCH
RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH \
    go build -trimpath -ldflags="-s -w" -o /out/cloudflare-dns-tui ./cmd/cloudflare-dns-tui

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /out/cloudflare-dns-tui /usr/local/bin/cloudflare-dns-tui
ENV TERM=xterm-256color
USER nonroot:nonroot
ENTRYPOINT ["/usr/local/bin/cloudflare-dns-tui"]
