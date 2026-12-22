# Daymark Homebrew Tap

Official Homebrew tap for [Daymark Bridge](https://daymark.so).

## Install

```sh
brew install daymark-ai/tap/daymark-bridge
brew services start daymark-bridge
```

Then open [`http://127.0.0.1:8090/setup`](http://127.0.0.1:8090/setup) to connect your cameras and [`http://127.0.0.1:8090`](http://127.0.0.1:8090) to scan the pairing QR code.

## Local MCP server

Run the Bridge's local Model Context Protocol (`stdio`) server from Claude Desktop, Cursor, or another MCP client:

```sh
daymark-bridge mcp
```

## Upgrade

```sh
brew upgrade daymark-ai/tap/daymark-bridge
brew services restart daymark-bridge
```

For full documentation, see [daymark.so/docs](https://daymark.so/docs).
