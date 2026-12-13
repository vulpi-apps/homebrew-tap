class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.0/vulpi-cli-v0.16.0-darwin-arm64.tar.gz"
      sha256 "0936f1463297c7e3736aba05ed8df309c787f80801274235d55b449b609eff30"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.0/vulpi-cli-v0.16.0-darwin-x86_64.tar.gz"
      sha256 "255c3781202790f6886302ed7ceed38754a83d2ad0405287c2a66d3282eb6ac2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.0/vulpi-cli-v0.16.0-linux-arm64.tar.gz"
      sha256 "407c78aebfd5bc0bbe9742b1a6bb2d34f985d63f91a1f297fed3d99f6fb369cb"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.0/vulpi-cli-v0.16.0-linux-x86_64.tar.gz"
      sha256 "8d1f4e6290a63524f780e823375375a7a167b7ec53ec467533d79a4de7d8b5cf"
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
