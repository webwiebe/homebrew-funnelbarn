class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.315"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.315.tar.gz"
      sha256 "7e3fe7f6d1450146caa535b99770ec577d498828453cc6a362214ddc18765cd7"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.315.tar.gz"
      sha256 "147f37ab1143a13d82ea3e4e1ddea1ab258b04f69f1e5eaac3d238ac94b12ba1"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
