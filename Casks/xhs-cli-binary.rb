cask "xhs-cli-binary" do
  arch arm: "arm64", intel: "x64"

  version "0.0.4"
  sha256 arm: "8d6b0dfe3bff329e2fdf31ae8c5446fe0fd66658ffd7788c18905a826fff9d3a",
         intel: "a60ec249c318c5f740b2f4c44f75675531a50c3cf5eb3f508418c31eaa9babcd"

  url "https://github.com/sitekeeply/xhs-cli/releases/download/#{version}/xhs-cli-v#{version}-macos-#{arch}.tar.gz"
  name "xhs-cli binary"
  desc "Precompiled read-only CLI and MCP with bundled Chromium"
  homepage "https://github.com/sitekeeply/xhs-cli"

  binary "xhs-cli-v#{version}-macos-#{arch}/xhs-cli"
  binary "xhs-cli-v#{version}-macos-#{arch}/xhs-mcp"
end
