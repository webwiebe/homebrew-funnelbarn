class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.322"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.322.tar.gz"
      sha256 "df9a65905283eee42099b995b7d7a1c11c01e2ba1cf121022f96ee3e83863f9b"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.322.tar.gz"
      sha256 "98f71e1b0c992c1ca00fb00802e0b4141ab8f8faf8301518e6b351527534a829"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
