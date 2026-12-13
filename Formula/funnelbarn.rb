class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.305"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.305.tar.gz"
      sha256 "8ec9ecdc7b6812d690324aba45fe8dea8e457557263ae002eb4ef6b3b965744a"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.305.tar.gz"
      sha256 "3ecdc66b1152a87f619e31a83a5d41645ab97f3231de19ca7309264c622bf3e5"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
