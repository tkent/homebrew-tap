class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev.21"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.21/cunnan_0.0.1-dev.21_darwin_arm64.tar.gz"
      sha256 "458f7fb315095973c5477cd42d2d58ff98b194f5fb3285ce623232353e4bf133"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.21/cunnan_0.0.1-dev.21_darwin_amd64.tar.gz"
      sha256 "6c861896e0255e4fd9166d54dfedbdedf40ec64bb9d67144c190faf532e98528"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.21/cunnan_0.0.1-dev.21_linux_arm64.tar.gz"
      sha256 "1ca26ebe6a5128eb24d9f854579cf4185e5113b03e53cf61b8b435fe9d5a5872"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.21/cunnan_0.0.1-dev.21_linux_amd64.tar.gz"
      sha256 "4ac5a838c8bce34adca3da0e361dd22c588bfa16b7bb5dc88a003acdb9912648"
    end
  end

  def install
    bin.install "cunnan", "cunnan-signin"
  end

  def caveats
    <<~EOS
      Git-sourced bundles need git on your PATH (the system git is fine).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cunnan --version")
    assert_match version.to_s, shell_output("#{bin}/cunnan-signin --version")
  end
end
