class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.19.0/vulpi-cli-v0.19.0-darwin-arm64.tar.gz"
      sha256 "6f0cf171a701a1843380cc1af8af21d48ab681db8b1d1b64b0df7c003d628e45"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.19.0/vulpi-cli-v0.19.0-darwin-x86_64.tar.gz"
      sha256 "7c24a9cb78c8f7c3326da39f306c09c687574492e545376a91f51667a0e53b2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.19.0/vulpi-cli-v0.19.0-linux-arm64.tar.gz"
      sha256 "f35161fea80b6c16142d3722e803cc6616b9b4cdea8dbe1a46ffa74ccf65bbeb"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.19.0/vulpi-cli-v0.19.0-linux-x86_64.tar.gz"
      sha256 "033013d09a180d3ba369b2b51374067ae4e9cdeac8beff58e4b1405dc552f41d"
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
