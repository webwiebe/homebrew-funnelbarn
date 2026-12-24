class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.310"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.310.tar.gz"
      sha256 "84857f63c8d4deef6d5e54fe54f032c1f3cbcf099f71b6ae1b24e1dfe9f3104f"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.310.tar.gz"
      sha256 "7d44f8b8dbde23b08c75f9c30a872ce87c2fa1b9051111e546d5b02d4ed5d795"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
