FROM caddy:builder AS builder

RUN xcaddy build \
    --with --with github.com/caddy-dns/cloudflare

FROM caddy:alpine

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
