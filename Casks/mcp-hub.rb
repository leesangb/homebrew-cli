cask "mcp-hub" do
  version "0.5.0"
  sha256 "ffc4d23eb3f09a43a83f4138c9cdaf980d2bfb8cfec0051ff109b1950b41769f"

  url "https://github.com/leesangb/mcp-hub/releases/download/v#{version}/MCP-Hub-macOS-arm64.dmg"
  name "MCP Hub"
  desc "Manage Model Context Protocol servers and tools"
  homepage "https://github.com/leesangb/mcp-hub"

  depends_on arch: :arm64

  app "mcp-hub.app"
  binary "#{appdir}/mcp-hub.app/Contents/MacOS/mcp-hub", target: "mh"
end
