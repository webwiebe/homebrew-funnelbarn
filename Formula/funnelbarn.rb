class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.323"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.323.tar.gz"
      sha256 "698f6467b1fc2ed5c8f1bbe9daae2b119dc30327b2d0d18161f7dc003f0ad495"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.323.tar.gz"
      sha256 "2b750d7584503e6c3da21f824105c7cb14dbb1e57e0e262af180d6840b49d44a"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
