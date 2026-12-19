class XhsCliBinary < Formula
  desc "Prebuilt native xhs-cli for SiteKeeply"
  homepage "https://github.com/sitekeeply/xhs-cli"
  version "0.0.1"
  depends_on :macos
  conflicts_with "xhs-cli", because: "both formulas link the xhs-cli executable"

  on_arm do
    url "https://github.com/sitekeeply/xhs-cli/releases/download/0.0.1/xhs-cli-v0.0.1-macos-arm64.tar.gz"
    sha256 "cd5b9a9fe45966fc3dabb414fb0da1256b2fe8cb097a454366993f3336239e4f"
  end

  on_intel do
    url "https://github.com/sitekeeply/xhs-cli/releases/download/0.0.1/xhs-cli-v0.0.1-macos-x64.tar.gz"
    sha256 "df2769212a978fafb4673847ef2315d54183efe490ebe2a8e1c4ce495c3ef6e0"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"xhs-cli", libexec/"xhs-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xhs-cli --version")
  end
end
