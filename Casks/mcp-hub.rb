cask "mcp-hub" do
  version "0.3.0"
  sha256 "c8014dda79cde916466189482bf37a5d48cf4c24d0c71d48e64f768f3733e580"

  url "https://github.com/leesangb/mcp-hub/releases/download/v#{version}/MCP-Hub-macOS-arm64.dmg"
  name "MCP Hub"
  desc "Manage Model Context Protocol servers and tools"
  homepage "https://github.com/leesangb/mcp-hub"

  depends_on arch: :arm64

  app "mcp-hub.app"
  binary "#{appdir}/mcp-hub.app/Contents/MacOS/mcp-hub", target: "mh"
end
