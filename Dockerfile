FROM caddy:2.10.2-builder AS builder
RUN xcaddy build --with github.com/caddy-dns/cloudflare

FROM caddy:2.10.2
COPY --form=builder /usr/bin/caddy /usr/bin/caddy

