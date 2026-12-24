class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.321"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.321.tar.gz"
      sha256 "4353a5b04b465c1f2c236647ae79c84bc5f859d636b629442a6e99c00641f37a"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.321.tar.gz"
      sha256 "8ec7b3fe121d83511fc866df2a9a66b5003a8ed2815bc0bcbd9434dbe0e3dc77"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
