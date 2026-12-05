class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.280"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.280.tar.gz"
      sha256 "d84df42616349a3bc1a3a5ab63c9f4aa3eef54345e600d8cc603e63d9d6fd764"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.280.tar.gz"
      sha256 "1edc105a19a674fb9c03d8d0204377ff9395c5a537f97fdc4f0d2a2d2e4c18fd"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
