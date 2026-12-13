class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.301"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.301.tar.gz"
      sha256 "addf747fe1cbfefb8f014bdd1e3b73b1f1215be5649223312505ba558bfb2f02"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.301.tar.gz"
      sha256 "77670cd4e8c28dff7b45e1769301daec6167b8b63f94570ea97bdb9a00eba4ef"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
