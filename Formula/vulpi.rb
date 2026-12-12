class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.14.0/vulpi-cli-v0.14.0-darwin-arm64.tar.gz"
      sha256 "01371b9c63dbd23de645e6ebf0a0da684a24e8deed6d9407c59e82190f5712f6"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.14.0/vulpi-cli-v0.14.0-darwin-x86_64.tar.gz"
      sha256 "46c7bf12ca6f66c1721d5d58338a85bbc9d697c93941ab869ffa5e611313f439"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.14.0/vulpi-cli-v0.14.0-linux-arm64.tar.gz"
      sha256 "05d2868eb8038f909a76d2f3e721daeee64554202d20e2f2f1a8bcececc10d2b"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.14.0/vulpi-cli-v0.14.0-linux-x86_64.tar.gz"
      sha256 "c790f553fbf1047fdbd512208922bfaf3a6394f3d4d82e62db2dae731b7d55b6"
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
