class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.20.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.1/vulpi-cli-v0.20.1-darwin-arm64.tar.gz"
      sha256 "c91a9dba1656bef6c53d98f32e7c8fbd42a36e2560aa603bad99d59e4b82e216"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.1/vulpi-cli-v0.20.1-darwin-x86_64.tar.gz"
      sha256 "7e64c3d3e8c061a8f95870a5a306798097d536bb24948bd145972424b2e75b68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.1/vulpi-cli-v0.20.1-linux-arm64.tar.gz"
      sha256 "c57f2331ff167ed6fba6f79fa8426a6ca87e05aa579c66d4574738ed37fed31e"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.1/vulpi-cli-v0.20.1-linux-x86_64.tar.gz"
      sha256 "5594e0d6a9ddc802bf7ad227af5c360df8fb7af1aa69bb4f2252fdc2c7ebdf56"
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
