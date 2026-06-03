FROM alpine:3.22.4

RUN apk add --no-cache mtr

ENTRYPOINT ["mtr"]
