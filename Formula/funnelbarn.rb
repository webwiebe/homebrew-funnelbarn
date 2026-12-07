class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.284"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.284.tar.gz"
      sha256 "31057eb129951c0e0fc51d11ef193f6405819a957a0bb371a1693bea9930cedc"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.284.tar.gz"
      sha256 "bc6d6b1877ebda8ddca13741750a600e4a6ab8775f6a8a24caca550d54a14daa"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
