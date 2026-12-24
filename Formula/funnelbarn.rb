class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.325"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.325.tar.gz"
      sha256 "a20df5d3b25a1a944594f47c0a777aa56867b5af1ecfaa4c359f020459b47007"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.325.tar.gz"
      sha256 "da2b9e909a65a0ed14ee5383cc7bdf497327ea0ac2e6222a3fa0758417de0359"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
