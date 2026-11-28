class CairnDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cairn-releases"
  version "0.0.1-dev14"
  license "Apache-2.0"

  conflicts_with "cairn", because: "both install the cairn binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev14/cairn_0.0.1-dev14_darwin_arm64.tar.gz"
      sha256 "f81000b5df50fbfc3820e3cc641d7af9906c7c597b6036fefb646427b4345b75"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev14/cairn_0.0.1-dev14_darwin_amd64.tar.gz"
      sha256 "29671af31c0da5d8c47e6671f3ee41d1004e2108628f50bec57a023fa3664a28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev14/cairn_0.0.1-dev14_linux_arm64.tar.gz"
      sha256 "1df7b01a210ded636cacddf0ffb84aa15e3d3f6fe4789a1e3041a2e1fc565c34"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev14/cairn_0.0.1-dev14_linux_amd64.tar.gz"
      sha256 "a061bb26c8bbcd360b7be2fc8adb278a592c6efb367a8812601b94b74f0da019"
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
