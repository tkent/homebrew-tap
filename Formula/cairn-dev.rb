class CairnDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cairn-releases"
  version "0.0.1-dev15"
  license "Apache-2.0"

  conflicts_with "cairn", because: "both install the cairn binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev15/cairn_0.0.1-dev15_darwin_arm64.tar.gz"
      sha256 "35c8b2d9c748515dc8c74219f25ae220c868a94ffeac56699e6c9e2726bad38f"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev15/cairn_0.0.1-dev15_darwin_amd64.tar.gz"
      sha256 "5500ff2cd1aaf0920dc2741cc55c87141e34416db9bdf6864d1305276f0f71f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev15/cairn_0.0.1-dev15_linux_arm64.tar.gz"
      sha256 "7c309bb1e5c777e834fbc9bfa1d2f5d742af6d04cf490c07a66663fc93ba86a3"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev15/cairn_0.0.1-dev15_linux_amd64.tar.gz"
      sha256 "0a3791602d0b4a0ae6ed301d4b47fdd11f64195b97b07df34b7f7cd58ba52517"
    end
  end

  def install
    bin.install "cairn"
  end

  def caveats
    <<~EOS
      Git-sourced bundles need git on your PATH (the system git is fine).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cairn --version")
  end
end
