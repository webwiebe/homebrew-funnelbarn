class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.319"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.319.tar.gz"
      sha256 "d171c45e01dd82d5d300e1505f7e24fae542b22e16e642519202755fc0676432"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.319.tar.gz"
      sha256 "de1db368fcadb0ae14f2cce3e3f9bbce6212811a5e808526ead6bcb10f66bf86"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
