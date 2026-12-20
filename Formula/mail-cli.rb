class MailCli < Formula
  desc "Prebuilt native mail-cli for SiteKeeply"
  homepage "https://github.com/sitekeeply/mail-cli"
  version "0.0.4"
  depends_on :macos

  on_arm do
    url "https://github.com/sitekeeply/mail-cli/releases/download/0.0.4/mail-cli-v0.0.4-macos-arm64.tar.gz"
    sha256 "61e614f31bde6b241cad36426fdcf9902f752b0b92affac63276367faf23403b"
  end

  on_intel do
    url "https://github.com/sitekeeply/mail-cli/releases/download/0.0.4/mail-cli-v0.0.4-macos-x64.tar.gz"
    sha256 "95d71fc4d3cb73891ab71324d58f25152e4e6dea58c6fc467d61d101db7db6ac"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"mail-cli", libexec/"mail-cli-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mail-cli --version")
  end
end
