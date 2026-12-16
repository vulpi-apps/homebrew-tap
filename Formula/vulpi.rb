class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.17.0/vulpi-cli-v0.17.0-darwin-arm64.tar.gz"
      sha256 "4deaf74895b3449c14fb11c24b64345391c6a8afcf48db245fa0030905b04290"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.17.0/vulpi-cli-v0.17.0-darwin-x86_64.tar.gz"
      sha256 "37f072bb50e1142a88667d8c88da060cc2733f6a8035b49b88b53d1a6bb2dbeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.17.0/vulpi-cli-v0.17.0-linux-arm64.tar.gz"
      sha256 "b2d6befc0035c3377cb3ff7c82f88efb79bdd567fbe1b578a603842ec8b52716"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.17.0/vulpi-cli-v0.17.0-linux-x86_64.tar.gz"
      sha256 "2728afb73992c2230a757863e6094248572912e0557afefcf85f9387f7304bef"
    end
  end

  def install
    bin.install "vulpi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vulpi info")
    help = shell_output("#{bin}/vulpi --help")
    assert_includes help, "vulpi"
    assert_includes help, "doctor"
  end
end
