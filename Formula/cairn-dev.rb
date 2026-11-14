class CairnDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cairn-releases"
  version "0.0.1-dev9"
  license "Apache-2.0"

  conflicts_with "cairn", because: "both install the cairn binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev9/cairn_0.0.1-dev9_darwin_arm64.tar.gz"
      sha256 "11436d0fef701008c0e2d530f267016300bd64fd59afb25f529a29b8448ac894"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev9/cairn_0.0.1-dev9_darwin_amd64.tar.gz"
      sha256 "ddd8ac8adddf7142cb0cc8a66fb41f3aac9f6d16d4d4645947a08f69eac20924"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev9/cairn_0.0.1-dev9_linux_arm64.tar.gz"
      sha256 "4528c294220b6ab4cbd7e69d34b0d40901161b90ffeae40b43607795b76c9260"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev9/cairn_0.0.1-dev9_linux_amd64.tar.gz"
      sha256 "69cf655b49d44d1e309a9a5a7a9a9efecd0ddcd077a4a0cb4b12f675cdc59890"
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
