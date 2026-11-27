class CairnDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cairn-releases"
  version "0.0.1-dev13"
  license "Apache-2.0"

  conflicts_with "cairn", because: "both install the cairn binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev13/cairn_0.0.1-dev13_darwin_arm64.tar.gz"
      sha256 "0f51d5fa7594c3514cd4d3f6fc33371e82f358a843b5f11594c9249aef6f9b4b"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev13/cairn_0.0.1-dev13_darwin_amd64.tar.gz"
      sha256 "d04c1c07a4877c70f6298ced8fcedcb8d1a8f132622b31953bdb48edeed6b691"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev13/cairn_0.0.1-dev13_linux_arm64.tar.gz"
      sha256 "09cf2bd11f95dc990891f73b063ee327cd84b9d4331b2af57ba77e1adf7cf3da"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev13/cairn_0.0.1-dev13_linux_amd64.tar.gz"
      sha256 "28ab9489e218b0d2a34b5b44fec854eaa269e75508fd0c27341c15d86b715972"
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
