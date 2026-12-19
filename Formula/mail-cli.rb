class MailCli < Formula
  desc "Prebuilt native mail-cli for SiteKeeply"
  homepage "https://github.com/sitekeeply/mail-cli"
  version "0.0.2"
  depends_on :macos

  on_arm do
    url "https://github.com/sitekeeply/mail-cli/releases/download/0.0.2/mail-cli-v0.0.2-macos-arm64.tar.gz"
    sha256 "85a25209481823da888fa4d18cbc75c55d2aba7f6e9c14bf5fee47db1ac1382a"
  end

  on_intel do
    url "https://github.com/sitekeeply/mail-cli/releases/download/0.0.2/mail-cli-v0.0.2-macos-x64.tar.gz"
    sha256 "78a3c0aa71a7ac990a081c874c9880c0682462b568fdbdc1a82fc766881d6d8a"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"mail-cli", libexec/"mail-cli-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mail-cli --version")
  end
end
