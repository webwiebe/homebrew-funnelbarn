class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.294"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.294.tar.gz"
      sha256 "7f311f5db368612fa46279e138a48b5c6135f5b2e9137d705b9e2ff167ebe5a2"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.294.tar.gz"
      sha256 "f11efd8b1e4bef7ff6329079cbf329e3fbd5326077847cbdec123cda71efa781"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
