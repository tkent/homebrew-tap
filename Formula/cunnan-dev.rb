class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev.28"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.28/cunnan_0.0.1-dev.28_darwin_arm64.tar.gz"
      sha256 "cf2a93de7abba7184b812e2effb6d0ec8b796d93e8bbd96a0526da3871cbc6e5"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.28/cunnan_0.0.1-dev.28_darwin_amd64.tar.gz"
      sha256 "802fb6ba5d4e81dd64a752f3bb136f502c25eef43c3c1a2457199ffe4f304a87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.28/cunnan_0.0.1-dev.28_linux_arm64.tar.gz"
      sha256 "a4ea8e9149e6e520c82e35135aa31c928d24ad9c8972a59f1a55b63f6b60a2d2"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.28/cunnan_0.0.1-dev.28_linux_amd64.tar.gz"
      sha256 "78887d24a713cdb9a994d5d29d37a30e5da32ac2be4854f7095e214630cddf77"
    end
  end

  def install
    bin.install "cunnan"
  end

  def caveats
    <<~EOS
      Git-sourced bundles need git on your PATH (the system git is fine).
      After an upgrade, if cunnan syncs in the background: cunnan daemon restart
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cunnan --version")
  end
end
