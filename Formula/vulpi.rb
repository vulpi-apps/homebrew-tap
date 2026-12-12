class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.13.0"
  license "MIT"

  # v0.13.0 provides a prebuilt Linux x86_64 CLI tarball.
  # Multi-OS tarballs (macOS arm64/x86_64 and Linux arm64) are populated for
  # v0.14.0+ by .github/workflows/update-formula.yml.
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.13.0/vulpi-cli-v0.13.0-linux-x86_64.tar.gz"
      sha256 "ff4a0d6b0a682e4e384a539b56aed9e43c677a912ff21a2f06189f183f9ae83e"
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
