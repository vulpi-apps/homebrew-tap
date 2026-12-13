class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.2/vulpi-cli-v0.16.2-darwin-arm64.tar.gz"
      sha256 "de73d28180c16167da623dc3beb293a54872f63d05ca2a956a87aec317d07d47"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.2/vulpi-cli-v0.16.2-darwin-x86_64.tar.gz"
      sha256 "35722c6ea4dd39439c41f9d48b96d423892ecdb18a7615b982c18d1678876a26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.2/vulpi-cli-v0.16.2-linux-arm64.tar.gz"
      sha256 "53c32e949584bdc5d1c979794b5f06098ce915c8eb25d773b3ba5c19447422b2"
    end

    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.2/vulpi-cli-v0.16.2-linux-x86_64.tar.gz"
      sha256 "683780f6a44719b60715d983fc705437c7b46dd8b91cb684439f9368a2b3666e"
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
