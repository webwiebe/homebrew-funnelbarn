class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.287"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.287.tar.gz"
      sha256 "4ee136be9e080077aef80e74377227383f1c8a49d6ad40b74e3e658bf5b8f174"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.287.tar.gz"
      sha256 "1b7f84da0f8ac33daf9c292b00000533ee77015b021218a6c00aa0b393a82442"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
