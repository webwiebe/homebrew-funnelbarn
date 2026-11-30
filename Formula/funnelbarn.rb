class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.268"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.268.tar.gz"
      sha256 "e4bcde7ab82f82fbdc0237dce45097c1ad9c72c80b776242b8181e95cf25966e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.268.tar.gz"
      sha256 "2d316cca2aa9cd827ec51c3c8c842a6700370a92229282a500e8fab973243f63"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
