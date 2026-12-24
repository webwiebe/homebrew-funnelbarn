class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.316"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.316.tar.gz"
      sha256 "f50cf5d8a68ca154a164859a7651e061e3ef43dd9da7ffd52397f0ad7492a0ed"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.316.tar.gz"
      sha256 "ea1e0af5a32a6ae2b2f5895af7a4bced8b7a232429b254e94b1038e19dcb5288"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
