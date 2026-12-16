class Vulpi < Formula
  desc "Cross-platform desktop application framework CLI written in V"
  homepage "https://vulpi-apps.github.io/"
  version "0.16.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.11/vulpi-cli-v0.16.11-darwin-arm64.tar.gz"
      sha256 "234378cfd9c1c06e52cc713104a06f5e73ff370be6e154cf007ac2db27e9ece7"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.11/vulpi-cli-v0.16.11-darwin-x86_64.tar.gz"
      sha256 "23dfe391dc813d3b662e8870fb327156e3d940d7add06f2937d9e2eaced43c97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.11/vulpi-cli-v0.16.11-linux-arm64.tar.gz"
      sha256 "cb470f8dbb3291a5a3092685cb1e712e54d61ece1b6ea488c121b1eb5f925a32"
    end
    on_intel do
      url "https://github.com/vulpi-apps/vulpi/releases/download/v0.16.11/vulpi-cli-v0.16.11-linux-x86_64.tar.gz"
      sha256 "b9064361773af469d3d6914e4b521a90d8f04af5765e99354c00e3a784b8ad2d"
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
