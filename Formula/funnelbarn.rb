class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.292"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.292.tar.gz"
      sha256 "8df72e61692b0add0cbfc83ca6d4a2705ef8b1e1e20b5c4f064d27a990609f64"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.292.tar.gz"
      sha256 "3ec56cc9ba9e4ee600829080688e56f21935919753d5369c13b9d29a43d009aa"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
