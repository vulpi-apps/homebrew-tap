class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.25.0/vulpi-cli-v0.25.0-darwin-arm64.tar.gz"
      sha256 "451912abfaf3b086d680dd4473b98c6cc57a650f5d06ef7134716a562d536f22"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.25.0/vulpi-cli-v0.25.0-darwin-x86_64.tar.gz"
      sha256 "50f67fda833b0fb59ff27742c3a359816c87235ac7645b3cd220533297628d86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.25.0/vulpi-cli-v0.25.0-linux-arm64.tar.gz"
      sha256 "cdf62ab01ce99e20121c50f1476aa21a749fcd3cc434f26ec7f2271d23c17dd4"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.25.0/vulpi-cli-v0.25.0-linux-x86_64.tar.gz"
      sha256 "829afe325699fa24f797ef45d850fbf4860e73dc0542f873b7fec766ed0ad9e5"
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
