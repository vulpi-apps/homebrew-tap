class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.17.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.17.1/vulpi-cli-v0.17.1-darwin-arm64.tar.gz"
      sha256 "984949d427d8ba019e7fe186d0427daaa3ddf5046ca0bb1a14222b743afe675d"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.17.1/vulpi-cli-v0.17.1-darwin-x86_64.tar.gz"
      sha256 "9e4209aa7523223280f18cc4920330d66800425e8e8231a0e7919b484cd2dd50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.17.1/vulpi-cli-v0.17.1-linux-arm64.tar.gz"
      sha256 "24a068388d2452543907b5ffe42f8cd7478acba7a2d78de0c40a26fdf59817c2"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.17.1/vulpi-cli-v0.17.1-linux-x86_64.tar.gz"
      sha256 "445aec7cd693d8a1ef711aa3cb177607a7973e654a2dccaf26015b0742045a2f"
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
