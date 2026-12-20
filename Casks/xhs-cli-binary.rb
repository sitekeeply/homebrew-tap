cask "xhs-cli-binary" do
  arch arm: "arm64", intel: "x64"

  version "0.0.5"
  sha256 arm: "976d97158da3a2656206032da594cd3ce7e047f351453bf588318b4efa531baf",
         intel: "7dcd4150207be407dc95fc22be7c00ed487332433850f349a55bab31e488ea6a"

  url "https://github.com/sitekeeply/xhs-cli/releases/download/#{version}/xhs-cli-v#{version}-macos-#{arch}.tar.gz"
  name "xhs-cli binary"
  desc "Precompiled read-only CLI and MCP with bundled Chromium"
  homepage "https://github.com/sitekeeply/xhs-cli"

  binary "xhs-cli-v#{version}-macos-#{arch}/xhs-cli"
  binary "xhs-cli-v#{version}-macos-#{arch}/xhs-mcp"
end
