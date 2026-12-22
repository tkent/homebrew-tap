class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev.25"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.25/cunnan_0.0.1-dev.25_darwin_arm64.tar.gz"
      sha256 "f4459284bf26cfec48fc818933bb7f29be4e071e667ffebc1745b8532024ef34"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.25/cunnan_0.0.1-dev.25_darwin_amd64.tar.gz"
      sha256 "8c1c42e094f677f56402a97728e530ae6f726c851c377510f9860e13b329c095"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.25/cunnan_0.0.1-dev.25_linux_arm64.tar.gz"
      sha256 "6934025fe04b7793f08fb65c2be352d069f49b12a5e4cd483cd31df301d43c99"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.25/cunnan_0.0.1-dev.25_linux_amd64.tar.gz"
      sha256 "7a816706f8fcdcb167c2a896eef570c54294cd71e7b98e40d4ee5f2074a7cc66"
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
