class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.4/vulpi-cli-v0.16.4-darwin-arm64.tar.gz"
      sha256 "aa7f7de05d50801a1713d6c9888d6b9f586d2761186192a7bd70384a64d46342"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.4/vulpi-cli-v0.16.4-darwin-x86_64.tar.gz"
      sha256 "37045eb32cd78ded6341575b63f9553f67d143fdbbfa112557caac427bf2d9a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.4/vulpi-cli-v0.16.4-linux-arm64.tar.gz"
      sha256 "59ebd9dd569adfb2c171740641f0043153ed3119795d4fff98f25830a456a74f"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.4/vulpi-cli-v0.16.4-linux-x86_64.tar.gz"
      sha256 "a99410c7b67eb1e843bd99a9ba7548ff32a24bcc13b52ac5f6cd83e99a1d3df9"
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
