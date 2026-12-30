# Serum

**Static API Documentation Generator & `llms.txt` Exporter for [Blood](https://github.com/anomalyco/blood)** (`rustdoc` for Blood) — written in pure, dependency-free Blood (`std` only).

[![CI](https://github.com/JRH89/serum/actions/workflows/ci.yml/badge.svg)](https://github.com/JRH89/serum/actions/workflows/ci.yml)
[![Release](https://github.com/JRH89/serum/actions/workflows/release.yml/badge.svg)](https://github.com/JRH89/serum/actions/workflows/release.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-dc2626.svg)](LICENSE)
[![BloodPkg](https://bloodpkg.org/badge/jrh89/serum.svg)](https://bloodpkg.org/pkg/jrh89/serum/)

🌐 **Live Site:** https://jrh89.github.io/serum/  
📖 **Live Generated Demo (Lancet API Docs):** https://jrh89.github.io/serum/demo/  
🤖 **Demo `llms.txt`:** https://jrh89.github.io/serum/demo/llms.txt

## Demo

<div align="center">
  <img src="docs/assets/serum-preview.gif" alt="Serum Demo" width="840">
  <br>
  <sub>Full 1080p launch video with audio: <a href="docs/assets/serum-demo.mp4"><code>docs/assets/serum-demo.mp4</code></a> · Interactive site: <a href="https://jrh89.github.io/serum/">jrh89.github.io/serum</a></sub>
</div>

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

## Blood DevTools Suite

Serum is part of a pure-Blood, zero-dependency developer tooling suite:

| Tool | Purpose | Links |
|---|---|---|
| **[lancet](https://jrh89.github.io/lancet/)** | Incremental mutation testing, interactive TUI & MCP server | [GitHub](https://github.com/JRH89/lancet) · [Landing Page](https://jrh89.github.io/lancet/) · [blood.so](https://blood.so/project/jrh89--lancet/) |
| **[vein](https://jrh89.github.io/vein/)** | Semantic Git diff, typed `needs`/`fails` effect-drift auditor & MCP server | [GitHub](https://github.com/JRH89/vein) · [Landing Page](https://jrh89.github.io/vein/) · [blood.so](https://blood.so/project/jrh89--vein/) |
| **[serum](https://jrh89.github.io/serum/)** | Effect-aware static API docs, `llms.txt` exporter & MCP server *(this repo)* | [GitHub](https://github.com/JRH89/serum) · [Landing Page](https://jrh89.github.io/serum/) · [blood.so](https://blood.so/project/jrh89--serum/) |
| **[bloodbank](https://jrh89.github.io/bloodbank/)** | Zero-recipe CLI tool installer & manager (`cargo install` for Blood) | [GitHub](https://github.com/JRH89/bloodbank) · [Landing Page](https://jrh89.github.io/bloodbank/) |
| **[ekg](https://jrh89.github.io/ekg/)** | Pure-Blood SVG & terminal charting library + CLI + MCP server | [GitHub](https://github.com/JRH89/ekg) · [Landing Page](https://jrh89.github.io/ekg/) |
| **[aorta](https://jrh89.github.io/aorta/)** | Pure-Blood HTTP router, middleware & OpenAPI 3.1 framework + CLI | [GitHub](https://github.com/JRH89/aorta) · [Landing Page](https://jrh89.github.io/aorta/) |
| **[coagulate](https://jrh89.github.io/coagulate/)** | Zod-style runtime schema validator & JSON Schema 2020-12 generator | [GitHub](https://github.com/JRH89/coagulate) · [Landing Page](https://jrh89.github.io/coagulate/) |
| **[plasma](https://jrh89.github.io/plasma/)** | Pure-Blood UI component kit & design system (`shadcn/ui` for Blood) | [GitHub](https://github.com/JRH89/plasma) · [Landing Page](https://jrh89.github.io/plasma/) |

## License

MIT — Copyright (c) 2026 Jared Hooker.
