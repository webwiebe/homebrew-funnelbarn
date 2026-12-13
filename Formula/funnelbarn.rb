class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.298"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.298.tar.gz"
      sha256 "0fb2ffeca6929a18eacb4706a2b2eb79dc65af38a2dba7169c7e40e7a2d7e69c"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.298.tar.gz"
      sha256 "1c57a4b2ad2b1bed6c5072c731d196d1ebc9547b67e059c9d209d905034c820f"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
