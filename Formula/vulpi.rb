class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.21.0/vulpi-cli-v0.21.0-darwin-arm64.tar.gz"
      sha256 "84c0b97f76a999f67aff7141f4fd8877f2b03ad60f384653f6f72ee423a87de0"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.21.0/vulpi-cli-v0.21.0-darwin-x86_64.tar.gz"
      sha256 "1db0fefd228d98c7a420afd391c7cd91a016475eed888b60d6a62e3d754b6ab3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.21.0/vulpi-cli-v0.21.0-linux-arm64.tar.gz"
      sha256 "5973c3c4dde6d892215bfaab86056d4c78801f856e6d8715f137ed1cba53d93f"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.21.0/vulpi-cli-v0.21.0-linux-x86_64.tar.gz"
      sha256 "d4ce2c1294e42328a2d0c28598b62133a32f1b1af5b07c3359da63e2dc70712f"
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
