class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.275"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.275.tar.gz"
      sha256 "e5c92ac2d6e1c76feed2b28504a0ddb3ca5873bedc69d67ead12d64b963b36b8"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.275.tar.gz"
      sha256 "408dd939dfe7c2887a984c8747d2fda3e128128728f7784a1f6802e6b3df559e"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
