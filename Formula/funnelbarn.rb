class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.308"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.308.tar.gz"
      sha256 "fde4f10e1eaba8f34e4eb4e77931c58a1a254a0ed80a03f59b7084283ee66acd"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.308.tar.gz"
      sha256 "2045d41ee9946b5a22a03af8c1c7b35e3ba9bd5eb4f376ba387d47d3cc3df629"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
