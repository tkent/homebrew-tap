class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev.29"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.29/cunnan_0.0.1-dev.29_darwin_arm64.tar.gz"
      sha256 "20e30fa73af141e9ff8512ab2384cacd8477d60c723aaf6bd97959f145f97160"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.29/cunnan_0.0.1-dev.29_darwin_amd64.tar.gz"
      sha256 "33ff673d88ce12a67e1ee5566f221a16a40ceac521630d59b710e0c872799fef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.29/cunnan_0.0.1-dev.29_linux_arm64.tar.gz"
      sha256 "0e4848611d4c5bef516d0766481f517da09b0cfde6ddffdfec94131b36e0d232"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.29/cunnan_0.0.1-dev.29_linux_amd64.tar.gz"
      sha256 "91779a2c0c857fddf8d7262cd67f0c8f805a887de2dfd0abaea77633ba4c4f8e"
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
