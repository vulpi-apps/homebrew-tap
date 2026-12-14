class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.9/vulpi-cli-v0.16.9-darwin-arm64.tar.gz"
      sha256 "3b5e330494c25ac053d220943a7d7757f91a25e3de5679c6d859d510c0267af7"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.9/vulpi-cli-v0.16.9-darwin-x86_64.tar.gz"
      sha256 "fbd4c6fbe38a831f450d4436c4121664a9d3e948437945511db3bab1e6e0480e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.9/vulpi-cli-v0.16.9-linux-arm64.tar.gz"
      sha256 "4801d8d2d69c29068f36d528ad8d70cebf5100197e4815fadd4aecccf467f6a2"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.9/vulpi-cli-v0.16.9-linux-x86_64.tar.gz"
      sha256 "5140107ca3f6902edcf910f70d6a4d56964d81aecf84a7da4e3b1839816f0d29"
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
