class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.304"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.304.tar.gz"
      sha256 "cc2d48bdd6f089a2d29345ab66a8ab45c5a946b56377219206c9fa5d5fa3e5d6"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.304.tar.gz"
      sha256 "4f902e0bba5af2dc4274fda45d46743022df0f9e9a63628f0572a218b737e412"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
