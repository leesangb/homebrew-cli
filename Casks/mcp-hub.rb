cask "mcp-hub" do
  version "0.4.0"
  sha256 "c907508407f04f9b361340e828a31da2543820590fe86e79e251de5139ce4f8f"

  url "https://github.com/leesangb/mcp-hub/releases/download/v#{version}/MCP-Hub-macOS-arm64.dmg"
  name "MCP Hub"
  desc "Manage Model Context Protocol servers and tools"
  homepage "https://github.com/leesangb/mcp-hub"

  depends_on arch: :arm64

  app "mcp-hub.app"
  binary "#{appdir}/mcp-hub.app/Contents/MacOS/mcp-hub", target: "mh"
end
