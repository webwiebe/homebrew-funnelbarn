class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.296"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.296.tar.gz"
      sha256 "f6e02ed21658e99714c97adca12015d673c5eb638a5e44220f65eb5cda64d442"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.296.tar.gz"
      sha256 "4d6e304620f9f1abd167c060328e2f8555e7e84fc1fc0b1349503abd0b90e348"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
