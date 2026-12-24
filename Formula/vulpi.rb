class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.23.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.23.1/vulpi-cli-v0.23.1-darwin-arm64.tar.gz"
      sha256 "86b0b255238e7f4351d465b0805849ed3d0bbca549592070a61fd6f35d7356bc"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.23.1/vulpi-cli-v0.23.1-darwin-x86_64.tar.gz"
      sha256 "e4456f42541488a0d53e74391e83a807b7b5c4928d7b92fae5900f283ee8eff0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.23.1/vulpi-cli-v0.23.1-linux-arm64.tar.gz"
      sha256 "011cf3ff583c2687136758f67b58951109da0311b118ccfdd90e01ddcb1be411"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.23.1/vulpi-cli-v0.23.1-linux-x86_64.tar.gz"
      sha256 "48fe5ea124d75ee6d57a789b1800b18f83a0e07be7f75b452475029fe2253fb5"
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
