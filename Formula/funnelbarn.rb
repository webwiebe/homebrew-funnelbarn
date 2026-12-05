class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.277"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.277.tar.gz"
      sha256 "8ad755b553bb0809270110c1fd7a95e42c7d3d888b51d1a7b64870da6276fc74"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.277.tar.gz"
      sha256 "d86af6639dd908f6ca21aeef9f3ac1e0822363209858dff77792f824c651c704"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
