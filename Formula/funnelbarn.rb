class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.318"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.318.tar.gz"
      sha256 "b03904c24aacfc999a25e5efe06d0f253a52b5c6ae4bf743cc0fdead669a1567"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.318.tar.gz"
      sha256 "18cbc7beb8942367f2da4c25782838d969f26759bcaf2ba473f49c989556f5e3"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
