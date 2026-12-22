class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.306"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.306.tar.gz"
      sha256 "e2bc30f14049bff1d60de47490dd0362fe1eb343af39b80464787f625f26491d"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.306.tar.gz"
      sha256 "3a57b7ffeeb7a2fea76a114cf8c2b51c4c2da45b55a295ed291b281a68afd2c5"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
