class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.7/vulpi-cli-v0.16.7-darwin-arm64.tar.gz"
      sha256 "a64347ff1a59fed031aaa91b4cf29d947ae624127e7be3df6d07b437989b58d2"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.7/vulpi-cli-v0.16.7-darwin-x86_64.tar.gz"
      sha256 "a9699765bc47080af7c6a1e1957af02b73287424ece12824697d7f43416b441f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.7/vulpi-cli-v0.16.7-linux-arm64.tar.gz"
      sha256 "f213897dc2bb310f10aa11c8cd12dd921b14707dacdeff5dc0d33b040057268c"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.7/vulpi-cli-v0.16.7-linux-x86_64.tar.gz"
      sha256 "423832f601a6f9b22e05bf0b4a0449ab8d09ab2f99b140ccd3086a1797d6db22"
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
