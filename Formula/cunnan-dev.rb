class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev.24"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.24/cunnan_0.0.1-dev.24_darwin_arm64.tar.gz"
      sha256 "746f2ee9b7851233665c92c0b442fa9ac93491b7b3eaf9b1d6b4428c3d644b60"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.24/cunnan_0.0.1-dev.24_darwin_amd64.tar.gz"
      sha256 "c30f18c216e079f8262f6ffa91a7aecb4cdc1bc2a50e476c82c95ea916c0f04c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.24/cunnan_0.0.1-dev.24_linux_arm64.tar.gz"
      sha256 "09b03fee76be52770487eaafcd2cd9c9778b616fe0b6c439f690082ccba5a198"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.24/cunnan_0.0.1-dev.24_linux_amd64.tar.gz"
      sha256 "ae1d660957bae68ed39304a400f697c9d99a239aac8d136b3aa004b90311c6ca"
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
