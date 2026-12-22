class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.22.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.1/vulpi-cli-v0.22.1-darwin-arm64.tar.gz"
      sha256 "7e9b850f826f177cbb6055bfd13945af6960332861473278d287ed700ce703df"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.1/vulpi-cli-v0.22.1-darwin-x86_64.tar.gz"
      sha256 "e0c0ffb7bf1f1f1779ee6e2f764f1d7966229cb4123d569da7638f7e1d374979"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.1/vulpi-cli-v0.22.1-linux-arm64.tar.gz"
      sha256 "b13284c9b675799d0892cfed74cb641562aba878ad3b4a4625d468de4a68ec82"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.1/vulpi-cli-v0.22.1-linux-x86_64.tar.gz"
      sha256 "1f3202038259e39e111f0d8f90ee8e23c118a3f921600af220a0bdab5bbb40d4"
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
