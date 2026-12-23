class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.22.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.2/vulpi-cli-v0.22.2-darwin-arm64.tar.gz"
      sha256 "ca42240fe35b03c288b0e0c3a2e68ada3703a8d01feac930f1b561e9e494805a"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.2/vulpi-cli-v0.22.2-darwin-x86_64.tar.gz"
      sha256 "adcfb48a12873c4de89fc8d4ad7543a8e929a3f81ec2b9a70c090e6c7c204152"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.2/vulpi-cli-v0.22.2-linux-arm64.tar.gz"
      sha256 "a2ce8a4b467dc3e23bf1ef2e0242003aaa769023afe9ea9b70b24ad87e7c6acf"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.22.2/vulpi-cli-v0.22.2-linux-x86_64.tar.gz"
      sha256 "73d74ca04767e87b386cd62a674a732f2ec2bf6e264ebc8dce38b9690a9ed35a"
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
