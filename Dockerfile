FROM caddy:2.11.9@sha256:ba5419d52b77fc3e52d78418342ed27f009d9d36dbae790d12a5dfbbde1b4ab7
RUN apk add --no-cache libcap \
 && setcap -r /usr/bin/caddy \
 && apk del --no-cache libcap
USER 1000:1000
CMD ["caddy", "run", "--config", "/etc/caddy/caddy.json"]
