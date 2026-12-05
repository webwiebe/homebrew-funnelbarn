class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.278"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.278.tar.gz"
      sha256 "f2a6f32d2af0b7b93ae79049cb76ebaf43ebd674a4fcef4ca5c1d9f0fdd4f8f2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.278.tar.gz"
      sha256 "8e66461647355e0adaed6ba98b0946dace5bbe560f9d002d5e4150327e02a157"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
