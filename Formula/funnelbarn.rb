class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.307"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.307.tar.gz"
      sha256 "a0f81b5616d75cf32e5779797184e956c61554f5b38d7f54aff540fd60942150"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.307.tar.gz"
      sha256 "128329758468aa465bc68a83e7cf4f46cf27a0bc8b3409cc430b76b497b8fbbc"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
