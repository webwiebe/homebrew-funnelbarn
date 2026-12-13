class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.290"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.290.tar.gz"
      sha256 "4f7dc298f11cd7a592ec0356507bb0e99e66387a3d6aa68ee13eec0bcacf8498"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.290.tar.gz"
      sha256 "cdf8323f1a94434b0a7ef83e3e9f77591ca96823bea07fdb7911df0c9a69dfde"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
