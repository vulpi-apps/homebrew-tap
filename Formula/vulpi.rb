class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.6/vulpi-cli-v0.16.6-darwin-arm64.tar.gz"
      sha256 "dac0be497ee89d46d44dd9ad4641d3ac9a354fec9b6ae61cbbfb89d5d6e41f8d"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.6/vulpi-cli-v0.16.6-darwin-x86_64.tar.gz"
      sha256 "9a4412756c8398e6383a5623dbad79d9e88e7fe258319602dcc2fb0b6b8fb6ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.6/vulpi-cli-v0.16.6-linux-arm64.tar.gz"
      sha256 "ec67e51f253ba60492e0d7ed25b80548975ae077eb92800fb98351e069f97cf7"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.6/vulpi-cli-v0.16.6-linux-x86_64.tar.gz"
      sha256 "f6b01e742be1b9a0a772cb669cfe0a64157e7ca75c8d7e530d5a79efb51816b2"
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
