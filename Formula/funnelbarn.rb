class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.320"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.320.tar.gz"
      sha256 "15243895d35b9a7f9bd3578316f934f539d5b9d84ba856095ed8e98c2a0deeba"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.320.tar.gz"
      sha256 "074742978dc7109849e7e08e4351857bb0e1e88f2381d45324616ec66dca0f6c"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
