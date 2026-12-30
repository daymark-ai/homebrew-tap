# Daymark Homebrew Tap

Official Homebrew tap for [Daymark Bridge](https://daymark.so).

## Install

### Menu bar app (recommended on macOS)

```sh
brew install --cask daymark-ai/tap/daymark-bridge
```

Installs **Daymark Bridge.app** into `/Applications` with bundled Node.js, FFmpeg, Launch at Login, sleep prevention, and a built-in setup window.

### CLI & background service

```sh
brew install daymark-ai/tap/daymark-bridge
brew services start daymark-bridge
```

Then open [`http://127.0.0.1:8090`](http://127.0.0.1:8090) to pair your phone and connect your cameras. Changes apply live with no restart required.

## Local MCP server

Run the Bridge's local Model Context Protocol (`stdio`) server from Claude Desktop, Cursor, or another MCP client:

```sh
daymark-bridge mcp
```

## Upgrade

Menu bar app:

```sh
brew upgrade --cask daymark-ai/tap/daymark-bridge
```

CLI & background service:

```sh
brew upgrade daymark-ai/tap/daymark-bridge
brew services restart daymark-bridge
```

For full documentation, see [daymark.so/docs](https://daymark.so/docs).
