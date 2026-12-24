# capy-discord

I use [Capy](https://capy.ai) all day and I'm in Discord all day, so I put one inside the other.

Mention the bot in a channel and it starts a Capy thread, with a Discord thread to go with it. Write there and it goes to Capy. DMs work the same way. `/capy` opens a panel with the rest: threads, Captains, issues, automations and what it all costs.

It's written in [Blood](https://blood-lang.org), and the Discord part is my own library, from the WebSocket frames up.

> This is for internal use. Blood is pre-alpha and nobody has audited its TLS, so use keys you can throw away.

## Run it

You need Blood 0.0.19, clang and lld.

```sh
cp .env.example .env    # fill in the two keys
set -a; . ./.env; set +a
blood pkg fetch
blood build bot.main -o capy-bot
./capy-bot
```

Or with Docker, which is how it goes on Coolify. Keep `/data` on a volume, because that's where it remembers which channel belongs to which thread.

```sh
docker build -t capy-bot .
docker run --env-file .env -v capy-bot:/data capy-bot
```

In the Discord developer portal, turn on Message Content Intent. Invite the bot with the `bot` and `applications.commands` scopes, and let it send messages, attach files, read history, and create and manage threads.

Only the people in `DISCORD_ALLOWED_USERS` can use it. They're spending your credits.

## In a thread

Everything you write goes to Capy, except these:

- `stop` stops the run
- `mute` and `unmute`
- `aside lunch?` stays between people
- `status`, `archive`, `unarchive`, `unlink`

## The code

- `discord/` is the library: `ws` for the socket, `gateway` for the session, `rest` for everything you send
- `capy/` is the API client
- `bot/` is the bot

```sh
blood test
```
