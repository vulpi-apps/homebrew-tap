class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.15.0/vulpi-cli-v0.15.0-darwin-arm64.tar.gz"
      sha256 "a8428624ab6a7d924e5dcae4a28db0b633a9e435d825ef28a2e448b8fa131088"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.15.0/vulpi-cli-v0.15.0-darwin-x86_64.tar.gz"
      sha256 "1b15746cffe52d0657678a8529d5c696143a9481fa7e9e3b28c6b8fab4980aae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.15.0/vulpi-cli-v0.15.0-linux-arm64.tar.gz"
      sha256 "25edf791bf20f61de25091f2be594b832bf79a23836cd8a4d6425c9cbe3fe131"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.15.0/vulpi-cli-v0.15.0-linux-x86_64.tar.gz"
      sha256 "85b0452d4d52ea54f790c2087f86eca5bf784b7920bd7830ad01dd8eae6d2e8b"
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
