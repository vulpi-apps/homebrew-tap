class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.1/vulpi-cli-v0.16.1-darwin-arm64.tar.gz"
      sha256 "894198b551d010504cdba8d4ac2946b8062945d49c2bb82955a0c26ace8d2129"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.1/vulpi-cli-v0.16.1-darwin-x86_64.tar.gz"
      sha256 "3628284808c048737c8794910bbf8e9b8d186d7e19c2724ca8aae97960f966e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.1/vulpi-cli-v0.16.1-linux-arm64.tar.gz"
      sha256 "c96ff92846715001ee9dc50c231a72550f126430f931c5c0f0c5d21fa6f52378"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.1/vulpi-cli-v0.16.1-linux-x86_64.tar.gz"
      sha256 "640b0772e704c3a67b8a22dad321b3e6e0e867b5c9aa0697da0557700f51b219"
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
