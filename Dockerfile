FROM caddy:2.11.9@sha256:4851e54a46b206517c574821bb5cc67f170d2156041e9fbc4c9193b45e84a75b
RUN apk add --no-cache libcap \
 && setcap -r /usr/bin/caddy \
 && apk del --no-cache libcap
USER 1000:1000
CMD ["caddy", "run", "--config", "/etc/caddy/caddy.json"]
