class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.288"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.288.tar.gz"
      sha256 "b9b02fd349446ebf75a06e03d6583fb453bea84ba4cdb41bc7fa318fd1edb446"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.288.tar.gz"
      sha256 "341f8446accdac923d5ec74f128bb31e69367019a1f8656869a7c2016f765090"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
