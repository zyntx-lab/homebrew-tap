class PeripheryMcpServer < Formula
  desc "Model Context Protocol server for Periphery Swift code analysis"
  homepage "https://github.com/zyntx-lab/periphery-mcp-server"
  url "https://github.com/zyntx-lab/periphery-mcp-server/releases/download/v1.0.0/periphery-mcp-server"
  version "1.0.0"
  sha256 "81b385ebd21b10b2b8eeeafdbf110eac48023b71987acf74e3a88546652dc37e"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "periphery-mcp-server"
  end

  def caveats
    <<~EOS
      To use with Claude Desktop, add to your configuration:
      ~/Library/Application Support/Claude/claude_desktop_config.json

      {
        "mcpServers": {
          "periphery": {
            "command": "#{bin}/periphery-mcp-server"
          }
        }
      }

      Then restart Claude Desktop.

      Note: Periphery CLI must be installed separately:
        brew install peripheryapp/periphery/periphery
    EOS
  end

  test do
    # Test that the binary runs and responds to version-related requests
    assert_match "Model Context Protocol", shell_output("#{bin}/periphery-mcp-server --help 2>&1", 1)
  end
end
