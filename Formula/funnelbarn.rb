class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.300"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.300.tar.gz"
      sha256 "0008de7c10e618c215d82a2c6ee1fa6d7af453ad5aa99b9c6b74c2b86576d886"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.300.tar.gz"
      sha256 "d84958a53e299de3f4a145e41100da3410b76cdd51d771058eb1156c7ecc44fc"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
