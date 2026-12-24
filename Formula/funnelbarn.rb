class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.317"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.317.tar.gz"
      sha256 "3cdae43efe49920e6eb98571ae82ba38f1439dd70aaa6e015dee8b9b1ed7ec51"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.317.tar.gz"
      sha256 "27a2ff790519bd49c3aa587e19a77252a4bbb64ee2f0dad42790ac892cd07083"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
