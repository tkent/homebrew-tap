class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev17"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev17/cunnan_0.0.1-dev17_darwin_arm64.tar.gz"
      sha256 "4a19714ef77b0d03ef970ab00dd36ec31e8e633a6a872e6165bd899adf7ebfa2"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev17/cunnan_0.0.1-dev17_darwin_amd64.tar.gz"
      sha256 "b18e2b04837f08d5c65d0604ed5a7a9699452b46fc3b7bb53594a527dbee6a07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev17/cunnan_0.0.1-dev17_linux_arm64.tar.gz"
      sha256 "a0a8a19faafa010357cbf7682a9316aa5a66703a414bde3a3205cdc2838ac4b8"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev17/cunnan_0.0.1-dev17_linux_amd64.tar.gz"
      sha256 "62f84c32d1df20f0fa37d6b7a5ec826ccab25d3fd1a01bd3c0c1cf0c380d946c"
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
