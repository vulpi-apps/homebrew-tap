class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.22.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.3/vulpi-cli-v0.22.3-darwin-arm64.tar.gz"
      sha256 "0e9ddb59e34b7fd9ea155e3b87f3e687ddec40eb3c2b10cef4a3c9eff316afeb"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.3/vulpi-cli-v0.22.3-darwin-x86_64.tar.gz"
      sha256 "085d16c6e3febc7f919481673afe82c44f7c28fade82cfec6cf6f31f5f9230b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.3/vulpi-cli-v0.22.3-linux-arm64.tar.gz"
      sha256 "d8a39ebcd4ab8734dd5ff0545f1e6675b526d734ac87c558fdaa04a8c212ebbe"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.3/vulpi-cli-v0.22.3-linux-x86_64.tar.gz"
      sha256 "edec9f0977d7f7c0201ae489c78e8558376020155a71ed64b34d79368aeaf79f"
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
