class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.293"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.293.tar.gz"
      sha256 "e8d1eadfa0f6de39d18ad84b1c14dbc70f60336ca992cf4e15f65e2836dca321"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.293.tar.gz"
      sha256 "7d35a726e8b82845cb7e2c11183285da4377614e2f33b82d2bc3872f30aea889"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
