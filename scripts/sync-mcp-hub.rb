require "fileutils"
require "json"
require "rubygems/version"

release = JSON.parse($stdin.read)
tag = release.fetch("tag_name")
abort "Expected a stable MCP Hub release" unless tag.match?(/\Av\d+\.\d+\.\d+\z/) && !release.fetch("draft") && !release.fetch("prerelease")
version = Gem::Version.new(tag.delete_prefix("v"))
if version < Gem::Version.new("0.3.0")
  puts "#{tag} predates the MCP Hub cask"
  exit
end

assets = release.fetch("assets").select { |asset| asset.fetch("state") == "uploaded" }
image = assets.find { |asset| asset.fetch("name") == "MCP-Hub-macOS-arm64.dmg" }
checksum = image && image.fetch("digest", "").to_s[/\Asha256:([0-9a-f]{64})\z/, 1]
abort "Release is missing the DMG checksum or installer" unless checksum && assets.any? { |asset| asset.fetch("name") == "install.sh" }
path = "Casks/mcp-hub.rb"
if File.exist?(path)
  installed = File.read(path)[/^  version "(\d+\.\d+\.\d+)"$/, 1]
  abort "Cannot read the existing cask version" unless installed
  abort "Refusing to downgrade from #{installed} to #{version}" if Gem::Version.new(installed) > version
end

FileUtils.mkdir_p("Casks")
File.write(path, <<~CASK)
  cask "mcp-hub" do
    version "#{version}"
    sha256 "#{checksum}"

    url "https://github.com/leesangb/mcp-hub/releases/download/v\#{version}/MCP-Hub-macOS-arm64.dmg"
    name "MCP Hub"
    desc "Manage Model Context Protocol servers and tools"
    homepage "https://github.com/leesangb/mcp-hub"

    depends_on arch: :arm64

    app "mcp-hub.app"
    binary "\#{appdir}/mcp-hub.app/Contents/MacOS/mcp-hub", target: "mh"
  end
CASK
