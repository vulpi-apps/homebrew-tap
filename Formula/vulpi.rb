class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.24.0/vulpi-cli-v0.24.0-darwin-arm64.tar.gz"
      sha256 "b92c07ddd6d9d7d29747a8c9d408fc80d25e8344403919133ffc150968086a5d"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.24.0/vulpi-cli-v0.24.0-darwin-x86_64.tar.gz"
      sha256 "7c515c3e3f09bac57be5c620c05751bd8f288eecbfb84cd67f5db5b0cfbb2424"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.24.0/vulpi-cli-v0.24.0-linux-arm64.tar.gz"
      sha256 "06d13ffacc9405022f243afe7ba804e74e6787da3d2559c3501f879213a76b7a"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.24.0/vulpi-cli-v0.24.0-linux-x86_64.tar.gz"
      sha256 "218cae52b2f8fed7136b43160eaf6a0fc2cf7d0748499bbb1b222f1d5befeebb"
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
