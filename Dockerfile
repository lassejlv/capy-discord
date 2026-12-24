FROM ubuntu:24.04 AS build
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl git clang lld musl-dev
RUN curl -fsSL https://raw.githubusercontent.com/anomalyco/blood/v0.0.19/tools/install/install.sh -o /tmp/install.sh \
    && sh /tmp/install.sh --version 0.0.19
ENV PATH="/root/.blood/bin:${PATH}"
WORKDIR /src
COPY . .
RUN blood pkg fetch && BLOOD_CPU=generic blood build bot.main --target x86_64-unknown-linux-musl -o /capy-bot

FROM alpine:3.20
RUN apk add --no-cache ca-certificates && adduser -D -u 1000 bot && mkdir /data && chown bot /data
COPY --from=build /capy-bot /usr/local/bin/capy-bot
USER bot
ENV BOT_DATA=/data/bot.json
VOLUME /data
ENTRYPOINT ["capy-bot"]
