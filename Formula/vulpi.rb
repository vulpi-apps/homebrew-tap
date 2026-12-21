class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.20.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.2/vulpi-cli-v0.20.2-darwin-arm64.tar.gz"
      sha256 "41374922239d78b01e28adb20011a329868bb0c30a343ae823982a5dc1562d47"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.2/vulpi-cli-v0.20.2-darwin-x86_64.tar.gz"
      sha256 "742b20b9d6861e4eddd6a450d2299a714809d8b9f5493638160e13605eeacbef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.2/vulpi-cli-v0.20.2-linux-arm64.tar.gz"
      sha256 "13594d1a061bcdb58b4c8d80ab2dad545f71e33d2f5b792dc72042969395aad7"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.20.2/vulpi-cli-v0.20.2-linux-x86_64.tar.gz"
      sha256 "70736aaa7c4c430e96abc830b1d1a05cbf22e01cc9780ec299a75423e67a5354"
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
