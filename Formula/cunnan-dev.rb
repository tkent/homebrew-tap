class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev16"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev16/cairn_0.0.1-dev16_darwin_arm64.tar.gz"
      sha256 "207c950f7a50f8866cb5d75a032f2272f22d85845c6c0160b1dbe7c17f7e232a"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev16/cairn_0.0.1-dev16_darwin_amd64.tar.gz"
      sha256 "583c22eabcd54adba5cedbf5973bc7187241232ee81be1129f7e75e5190b33e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev16/cairn_0.0.1-dev16_linux_arm64.tar.gz"
      sha256 "74747cebe7efb290d9d74b4f7cfd14d0b43a84d4460d2326a1525c7ab1c12978"
    end
    on_intel do
      url "https://github.com/tkent/cairn-releases/releases/download/v0.0.1-dev16/cairn_0.0.1-dev16_linux_amd64.tar.gz"
      sha256 "b72f198b77cce21856621f64f1fe9ee0b545ccd2076ede58ce16635d5ea23e95"
    end
  end

  def install
    bin.install "cairn" => "cunnan" # dev16 predates the rename; the next release re-renders this file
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
