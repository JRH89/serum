# Serum

**Static API Documentation Generator & `llms.txt` Exporter for [Blood](https://github.com/anomalyco/blood)** (`rustdoc` for Blood) — written in pure, dependency-free Blood (`std` only).

[![CI](https://github.com/JRH89/serum/actions/workflows/ci.yml/badge.svg)](https://github.com/JRH89/serum/actions/workflows/ci.yml)
[![Release](https://github.com/JRH89/serum/actions/workflows/release.yml/badge.svg)](https://github.com/JRH89/serum/actions/workflows/release.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-dc2626.svg)](LICENSE)

🌐 **Live Site:** https://jrh89.github.io/serum/  
📖 **Live Generated Demo (Lancet API Docs):** https://jrh89.github.io/serum/demo/  
🤖 **Demo `llms.txt`:** https://jrh89.github.io/serum/demo/llms.txt

![Serum Social Preview](docs/assets/social-preview.png)

## Features

- **Effect-Aware API Cards:** Parses `///` doc comments, `namespace`, `pub`/`priv` visibility, signatures, `needs { ... }` capabilities, `fails { ... }` error sets, and computes purity (`is_pure = fn && needs == {}`).
- **Interactive Dark-Obsidian & Crimson HTML Site:** Single self-contained `index.html` with:
  - Instant client-side search (`/` keyboard shortcut) across names, signatures, and doc comments
  - **Effect & Purity Filter Pills:** `All`, `Pure (needs {})`, `Effectful`, `Fallible`, `Services & Layers`, `Types`
  - Namespace sidebar with item counts and clickable anchor links
  - Color-coded `pub`, `PURE`, `needs { ... }`, and `fails { ... }` badges
- **Agent-Ready `llms.txt` Exporter:** Emits a compact, structured Markdown API reference (`llms.txt`) alongside `index.html`, or directly to stdout via `serum llms [PATH]`.
- **Built-in MCP Server (`serum mcp`):** Exposes `serum_build` and `serum_llms` over JSON-RPC 2.0 stdio for coding agents.
- **Zero Dependencies:** Pure Blood `v0.0.25+` using only `std` (`std.bytes`, `std.sys.Fs`, `std.json.Cursor`, `std.io.StdinLineReader`).

## Install

### Prebuilt Binary (Linux x86_64 / macOS arm64)

```sh
curl -fsSL https://raw.githubusercontent.com/JRH89/serum/main/install.sh | sh
```

### Build from Source

```sh
git clone https://github.com/JRH89/serum.git
cd serum
blood test && blood check && blood lint && blood build -o serum
```

## Usage

```sh
# Build static HTML docs + llms.txt into ./docs-api
serum build .

# Custom output directory and title
serum build /path/to/project -o docs/api --title "My Package API Docs"

# Include priv and bare items
serum build . -o docs/internal --include-private

# Print compact llms.txt API reference to stdout
serum llms . > llms.txt

# Start the JSON-RPC 2.0 MCP stdio server
serum mcp
```

## MCP Configuration

Add `serum` to your MCP client (Claude Code, Cursor, Antigravity, etc.):

```json
{
  "mcpServers": {
    "serum": {
      "command": "serum",
      "args": ["mcp"]
    }
  }
}
```

### Exposed MCP Tools

| Tool | Description |
|---|---|
| `serum_build` | Builds `index.html` + `llms.txt` for a Blood project and returns JSON site stats. |
| `serum_llms` | Returns a compact structured `llms.txt` Markdown API reference for a Blood project. |

## Architecture

| File | Purpose |
|---|---|
| `types.blood` | `ItemKind`, `Visibility`, `DocItem`, `SerumConfig`, `SiteStats`, `SerumError` |
| `parser.blood` | Recursive `.blood` scanner (skips tests/manifests/build dirs), `///` doc extractor, effect/purity parser |
| `html.blood` | Self-contained dark-obsidian HTML site generator + `llms.txt` exporter |
| `mcp.blood` | JSON-RPC 2.0 stdio MCP server (`serum_build`, `serum_llms`) |
| `main.blood` | CLI (`build`, `llms`, `mcp`, `--help`, `--version`) |
| `serum_tests.blood` | Unit + end-to-end `TempDir` test suite |

## License

MIT — Copyright (c) 2026 Jared Hooker.
