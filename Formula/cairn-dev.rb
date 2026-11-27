class CairnDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cairn-releases"
  version "0.0.1-dev11"
  license "Apache-2.0"

  conflicts_with "cairn", because: "both install the cairn binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev11/cairn_0.0.1-dev11_darwin_arm64.tar.gz"
      sha256 "516e67fd49c593fd5ce4594a5ae3738695045345e40736e130b4844a715b2759"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev11/cairn_0.0.1-dev11_darwin_amd64.tar.gz"
      sha256 "478c838478de44fa7c8c6d1acba6ab922debb1ef92af81e7d73eb998972d5038"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev11/cairn_0.0.1-dev11_linux_arm64.tar.gz"
      sha256 "4c1002c102f68b34861bbe71dd3a29d9966bf0cd6757de8cfbd63bd4dff96b93"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev11/cairn_0.0.1-dev11_linux_amd64.tar.gz"
      sha256 "2a4de1893cb0b434001f6687f7a701304f12ef370d02f1a33a4c88bf61439471"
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
