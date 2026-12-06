class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.282"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.282.tar.gz"
      sha256 "b61fd87c6b000fcee8893d31786f6bbb7a92d54248c0024d86a691ac73a41b7c"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.282.tar.gz"
      sha256 "43e7d1b30d002c2f0042d0f691d70bc2ec196bc71aa2cbad225bc9feccd4e5f4"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
