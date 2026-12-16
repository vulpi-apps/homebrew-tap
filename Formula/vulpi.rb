class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.18.0/vulpi-cli-v0.18.0-darwin-arm64.tar.gz"
      sha256 "47589072843912560432857241779a658aed6454271916cbc2ff4ca5b1590879"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.18.0/vulpi-cli-v0.18.0-darwin-x86_64.tar.gz"
      sha256 "3ff93aa79c6ea9b799e83564630ae2a753361ccdeb04a0edf91742907c82b1d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.18.0/vulpi-cli-v0.18.0-linux-arm64.tar.gz"
      sha256 "e1b3c402d5d13bb20c0b85416f53fda7fd006f779a62bbbd3629f65b04e3ec9c"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.18.0/vulpi-cli-v0.18.0-linux-x86_64.tar.gz"
      sha256 "0c030eca31f1c8e982619e5341a278c9ab56aab0883d1cfe279d2cba5940545b"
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
