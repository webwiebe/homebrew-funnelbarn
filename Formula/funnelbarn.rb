class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.274"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.274.tar.gz"
      sha256 "3f27c0e15386e64087a22a9b5a6835f163fd82c3a68e7adaab8e84b55bc12089"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.274.tar.gz"
      sha256 "804838be6f1d0b46b98fe87bcde43e90d87386531ce20776c6c9ce7e9ed696db"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
