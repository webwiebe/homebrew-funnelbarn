class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.273"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.273.tar.gz"
      sha256 "3f28f5b7cf29f9f12c5629d2fda82ec48dfcfd1474d9fb39a73beb211ceec65b"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.273.tar.gz"
      sha256 "6ac410cce7a739f11bb3e80b69bc41fc605101189050aa34c223faad3deeffb9"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
