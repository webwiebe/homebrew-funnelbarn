class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.285"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.285.tar.gz"
      sha256 "21772a9b38ae17dd8d540670821dfb94ad86ddf1f35d90791eb2c7e134f6ab8e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.285.tar.gz"
      sha256 "93e689ad879d50a5fccac6f8d8d892ddac2d118c06381cbdc62453b2fcc19d2b"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
