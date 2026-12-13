class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.299"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.299.tar.gz"
      sha256 "391e0c48648d578055b2677077cbde4c02d586f1675d7abf58e35c398b96cf99"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.299.tar.gz"
      sha256 "a733a2a88b67ddfd41fed980b8fe843fea08e3de6ee9c4ea04191dc1273e0929"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
