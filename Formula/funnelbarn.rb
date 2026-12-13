class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.291"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.291.tar.gz"
      sha256 "591b1e2baf7963b29a472da8a257453e5ebdfdfef12f7297c5b6287bdbe2e65f"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.291.tar.gz"
      sha256 "d7965ad2ee54888b1ced53488809a739a7a6ea594399e5ab4436f1cb1c74da3f"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
