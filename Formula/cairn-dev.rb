class CairnDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cairn-releases"
  version "0.0.1-dev12"
  license "Apache-2.0"

  conflicts_with "cairn", because: "both install the cairn binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev12/cairn_0.0.1-dev12_darwin_arm64.tar.gz"
      sha256 "e5fb350effb02c498dc50b80f3ab633b7951f630239ede1d990e17534fc978db"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev12/cairn_0.0.1-dev12_darwin_amd64.tar.gz"
      sha256 "eac758b5ad395cfaecb86b5e1c5ef5b3e5f49c5f9c7e47b8d91c120fb2d87100"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev12/cairn_0.0.1-dev12_linux_arm64.tar.gz"
      sha256 "ba4a8b1ddf31c42ad426035c93a42a4933d5114da6d5c9d23e42ae14a7cf9ec3"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev12/cairn_0.0.1-dev12_linux_amd64.tar.gz"
      sha256 "cdcbfa405047e2fd77172c7b63a1b1338cb09b78d36fd7e93b82dd3ff4412254"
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
