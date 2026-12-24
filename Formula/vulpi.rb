class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.23.0/vulpi-cli-v0.23.0-darwin-arm64.tar.gz"
      sha256 "351b0edcfdece7b290f82d98d0e2bf7567f383e3a88d6d7ef97634dd83e5815b"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.23.0/vulpi-cli-v0.23.0-darwin-x86_64.tar.gz"
      sha256 "374365b3bb99c17a77bdd2f28b76ed353c0f83b1608c2cbaea3c412fc570c667"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.23.0/vulpi-cli-v0.23.0-linux-arm64.tar.gz"
      sha256 "0cced0a54d5a21ad63cd4919ef09fd6213687e3bdd05250798f0df863688ae83"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.23.0/vulpi-cli-v0.23.0-linux-x86_64.tar.gz"
      sha256 "f82f2e6f7b16d2a11cfb62c607ee4943b64420895277b1f652d78022a283d5e2"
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
