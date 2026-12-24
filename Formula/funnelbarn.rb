class Funnelbarn < Formula
  desc "Self-hosted web analytics server"
  homepage "https://github.com/wiebe-xyz/funnelbarn"
  version "0.6.309"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-amd64-0.6.309.tar.gz"
      sha256 "d95b8b93a944b2c7a32ebe683bf5bb559fd8974fcbe80924d7a828e1e93ead30"
    elsif Hardware::CPU.arm?
      url "https://webwiebe.nl/brew/funnelbarn-darwin-arm64-0.6.309.tar.gz"
      sha256 "3b3f7ba019913c36fa3050ba8aad5b4988783ed5c995a58813c0d7180aca905b"
    end
  end

  def install
    bin.install "funnelbarn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/funnelbarn version")
  end
end
