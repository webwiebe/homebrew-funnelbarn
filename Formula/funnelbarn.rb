class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.295"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.295.tar.gz"
      sha256 "ad23fac7660ad83d0166a4083a3f2188cef9629710881415b04846c9a4fb7c60"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.295.tar.gz"
      sha256 "4c16fe5473d9750c6e0fd23a73da5e042f8153a4dcf0e2cb92fc7de718bbf9b0"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
