# Zyntx Lab Homebrew Tap

Official Homebrew tap for Zyntx Lab projects.

## Installation

```bash
brew tap zyntx-lab/tap
```

## Available Formulae

### periphery-mcp-server

Model Context Protocol server for Periphery Swift code analysis.

```bash
brew install zyntx-lab/tap/periphery-mcp-server
```

**Requirements:**
- macOS (Apple Silicon)
- Periphery CLI: `brew install peripheryapp/periphery/periphery`

**Configuration:**

Add to `~/Library/Application Support/Claude/claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "periphery": {
      "command": "/opt/homebrew/bin/periphery-mcp-server"
    }
  }
}
```

Then restart Claude Desktop.

## Documentation

See individual project repositories for detailed documentation:
- [periphery-mcp-server](https://github.com/zyntx-lab/periphery-mcp-server)

## License

Individual formulae are licensed according to their respective projects.
