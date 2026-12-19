cask "xhs-cli-binary" do
  arch arm: "arm64", intel: "x64"

  version "0.0.2"
  sha256 arm: "5cd2e45e7274fd8c7e2f52889f1c76a4245746d72b74db334fbb20e4ae4da3e6",
         intel: "6ab722678a6f5f9b1aa545c572a88b78b0580880c7fec92b36ff35522e52bd21"

  url "https://github.com/sitekeeply/xhs-cli/releases/download/#{version}/xhs-cli-v#{version}-macos-#{arch}.tar.gz"
  name "xhs-cli binary"
  desc "Precompiled read-only CLI and MCP with bundled Chromium"
  homepage "https://github.com/sitekeeply/xhs-cli"

  binary "xhs-cli-v#{version}-macos-#{arch}/xhs-cli"
  binary "xhs-cli-v#{version}-macos-#{arch}/xhs-mcp"
end
