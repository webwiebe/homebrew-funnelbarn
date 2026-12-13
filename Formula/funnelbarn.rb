class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.303"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.303.tar.gz"
      sha256 "dd38768ba4c69fed4b47089a24f727357b040edda1d1289e88e44c80eaa4189b"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.303.tar.gz"
      sha256 "9c22ace1a7ab4da21f682ac9424dea1a9abb716c7c505d9295e89096704a9941"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
