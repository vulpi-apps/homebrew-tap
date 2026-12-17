class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.0/vulpi-cli-v0.20.0-darwin-arm64.tar.gz"
      sha256 "ac50db7497035aa59582baaef21e325dcd79f0b2cbfc521cea3faf8b8ba8107c"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.0/vulpi-cli-v0.20.0-darwin-x86_64.tar.gz"
      sha256 "7d566994cdfaa8b36b98d2d823f8db3adaca5f69544c07f2ac0b1f823d267f0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.0/vulpi-cli-v0.20.0-linux-arm64.tar.gz"
      sha256 "dabfe32e189eeb9f1bf53f3864027c039697ef1aac6eaa8b596f015b006556e3"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.0/vulpi-cli-v0.20.0-linux-x86_64.tar.gz"
      sha256 "fb51a1954f9974ac750fcda1e8687fd0207815c9a7940bdc9c64432b33575f49"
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
