class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.0/vulpi-cli-v0.22.0-darwin-arm64.tar.gz"
      sha256 "2fb9502d55deb277d692712dd9eaa4ee8c54c0dcb1d0c9b53b7cf065760b3b35"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.0/vulpi-cli-v0.22.0-darwin-x86_64.tar.gz"
      sha256 "5175a64071fcb47ee4f54668f31679a4025b7343c5cc5e41bce34fede5ed11bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.0/vulpi-cli-v0.22.0-linux-arm64.tar.gz"
      sha256 "ee12dd994853c05ef75abd40322eca0d7fe0b1fc6b5706d389612bb890083537"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.0/vulpi-cli-v0.22.0-linux-x86_64.tar.gz"
      sha256 "52f978814f0969c8e94a16e06f71165b8fd5513b3d32007cecb2805c3c2034a1"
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
