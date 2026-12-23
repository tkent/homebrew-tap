class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev.27"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.27/cunnan_0.0.1-dev.27_darwin_arm64.tar.gz"
      sha256 "bba4ba83942e5772d4dcd1b4b103caedc9661af40bf597f67f2bc77eb695d577"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.27/cunnan_0.0.1-dev.27_darwin_amd64.tar.gz"
      sha256 "ff461686ebc934f9f5004660e6531d0e284bd594375599d43be761b09086d7db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.27/cunnan_0.0.1-dev.27_linux_arm64.tar.gz"
      sha256 "7fa137068ff49d778552083a8b59a7a9e57552844fedf8f7152589af2803bbf9"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.27/cunnan_0.0.1-dev.27_linux_amd64.tar.gz"
      sha256 "8c8dcc91ebcbaa95bedd64f89d4edcc0da4efa9ac0dd63795b777bc150e3d214"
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
