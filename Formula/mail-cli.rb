class MailCli < Formula
  desc "Prebuilt native mail-cli for SiteKeeply"
  homepage "https://github.com/sitekeeply/mail-cli"
  version "0.0.1"
  depends_on :macos

  on_arm do
    url "https://github.com/sitekeeply/mail-cli/releases/download/0.0.1/mail-cli-v0.0.1-macos-arm64.tar.gz"
    sha256 "f982a7c85a3269a4343b8922c4452b8b50eb45aaae3df0faefb0003db6881173"
  end

  on_intel do
    url "https://github.com/sitekeeply/mail-cli/releases/download/0.0.1/mail-cli-v0.0.1-macos-x64.tar.gz"
    sha256 "ffe843f6155f20db4b0fa4141929ef5fb5444684b01514154eb95ebb71603650"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"mail-cli", libexec/"mail-cli-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mail-cli --version")
  end
end
