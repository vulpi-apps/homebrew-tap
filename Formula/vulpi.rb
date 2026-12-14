class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.10/vulpi-cli-v0.16.10-darwin-arm64.tar.gz"
      sha256 "961c0a01ddfaed0410ae6b351d022faa5050d83c1456def349a935de8f108ab0"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.10/vulpi-cli-v0.16.10-darwin-x86_64.tar.gz"
      sha256 "1c219933ae1b85bd867dd81c504daef9518e0f78660223eb0c01dcdb0d9d09de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.10/vulpi-cli-v0.16.10-linux-arm64.tar.gz"
      sha256 "3bd396d2953e64b057bfb3167f98fced25c26b526ca9ff745a3bc8da48aa43e7"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.10/vulpi-cli-v0.16.10-linux-x86_64.tar.gz"
      sha256 "0de463b0c8751cd14da536df56ba01992866629d4d7d2138100e57335cbce114"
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
