class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.5/vulpi-cli-v0.16.5-darwin-arm64.tar.gz"
      sha256 "65515200a9775acb47e29618c8d85a2948117cfc306db42afdf76e2203144809"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.5/vulpi-cli-v0.16.5-darwin-x86_64.tar.gz"
      sha256 "7365d335695af066d8a21b438d0a8bbcd798c55f46a69a1c79af7dfc1d515ced"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.5/vulpi-cli-v0.16.5-linux-arm64.tar.gz"
      sha256 "b2e0ce2cd1d31eea6e039009fb31d718a40c399441925ff267c9aa5b4137db04"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.5/vulpi-cli-v0.16.5-linux-x86_64.tar.gz"
      sha256 "cbe2a9951221f542faf7202f6be0ccf383165bee778a4c9b84e1647d904d055f"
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
