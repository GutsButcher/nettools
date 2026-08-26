FROM alpine:3.24

RUN apk add --no-cache \
      curl \
      openssl \
      netcat-openbsd \
      inetutils-telnet \
      bind-tools \
      iproute2-ss \
      net-tools \
      postgresql16-client \
      mariadb-client \
 && for b in curl openssl nc telnet nslookup dig ss netstat psql mariadb vi; do \
      command -v "$b" >/dev/null || { echo "MISSING: $b"; exit 1; }; \
    done

CMD ["/bin/sh"]
