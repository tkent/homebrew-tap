class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev19"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev19/cunnan_0.0.1-dev19_darwin_arm64.tar.gz"
      sha256 "3d8b4821b8f2f4b3a0a9a8fd080bb8b51092bf3e5eb5d2af74c2b1093689fa73"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev19/cunnan_0.0.1-dev19_darwin_amd64.tar.gz"
      sha256 "6c7e7c1f96f3d08befbe372f492b83761672f8cfde75903769e78e4890f96824"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev19/cunnan_0.0.1-dev19_linux_arm64.tar.gz"
      sha256 "fa0c0c8ceb090449af5bb852a98906fffe114b499ab2471cc1e983f59dfd9267"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev19/cunnan_0.0.1-dev19_linux_amd64.tar.gz"
      sha256 "11ab0edc0a499d38a0b6821beb3fd3830875efb7da03a04a39a83bfe8c08007f"
    end
  end

  def install
    bin.install "cunnan"
  end

  def caveats
    <<~EOS
      Git-sourced bundles need git on your PATH (the system git is fine).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cunnan --version")
  end
end
