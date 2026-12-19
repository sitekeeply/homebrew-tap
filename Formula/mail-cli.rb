class MailCli < Formula
  desc "Prebuilt native mail-cli for SiteKeeply"
  homepage "https://github.com/sitekeeply/mail-cli"
  version "0.0.3"
  depends_on :macos

  on_arm do
    url "https://github.com/sitekeeply/mail-cli/releases/download/0.0.3/mail-cli-v0.0.3-macos-arm64.tar.gz"
    sha256 "df4deb06fe75f3133e974440acc6763e9b969efdb2f0ae201047794332e1847f"
  end

  on_intel do
    url "https://github.com/sitekeeply/mail-cli/releases/download/0.0.3/mail-cli-v0.0.3-macos-x64.tar.gz"
    sha256 "e01188f5b0aef3c9418a91d9e75c174a118f956992efd0312f40679d11f3c707"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"mail-cli", libexec/"mail-cli-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mail-cli --version")
  end
end
