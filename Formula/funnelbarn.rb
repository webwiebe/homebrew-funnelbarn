class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.283"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.283.tar.gz"
      sha256 "b65acc090c9f3a591a6851ad7ea74f1ee836b3c0b93e09c7ac833793a61297f1"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.283.tar.gz"
      sha256 "75543bbbe2cb84c90f28accd660abfcb38ac1ce67882bb2c750ac4e8bc5520e1"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
