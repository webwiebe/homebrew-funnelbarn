class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.279"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.279.tar.gz"
      sha256 "c185cc44ee9faab7183d770f4d859629dddc841c58156f1c460c2076cb31c18e"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.279.tar.gz"
      sha256 "3fb109da70d0125b75c8eb3a8a53b374d52a9c60a75af61618ff0813917a3c09"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
