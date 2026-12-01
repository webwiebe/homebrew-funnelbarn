class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.269"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.269.tar.gz"
      sha256 "363ea79d9cc72354dcbb199f5afd931995e4f1dd79be94b5ab82b2f476352eea"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.269.tar.gz"
      sha256 "b21f1a40adbfc1d969fa4983caf416ab833353c9617185abe4e2197555d0a856"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
