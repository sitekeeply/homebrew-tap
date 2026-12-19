cask "xhs-cli-binary" do
  arch arm: "arm64", intel: "x64"

  version "0.0.1"
  sha256 arm: "cd5b9a9fe45966fc3dabb414fb0da1256b2fe8cb097a454366993f3336239e4f",
         intel: "df2769212a978fafb4673847ef2315d54183efe490ebe2a8e1c4ce495c3ef6e0"

  url "https://github.com/sitekeeply/xhs-cli/releases/download/#{version}/xhs-cli-v#{version}-macos-#{arch}.tar.gz"
  name "xhs-cli binary"
  desc "Precompiled read-only CLI and MCP with bundled Chromium"
  homepage "https://github.com/sitekeeply/xhs-cli"

  binary "xhs-cli-v#{version}-macos-#{arch}/xhs-cli"
  binary "xhs-cli-v#{version}-macos-#{arch}/xhs-mcp"
end
