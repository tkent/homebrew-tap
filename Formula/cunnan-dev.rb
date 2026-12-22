class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev.26"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.26/cunnan_0.0.1-dev.26_darwin_arm64.tar.gz"
      sha256 "2eeb400ddf2bb83771aa98274e9e1fc0b44386121df3868ced4275285d4065e1"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.26/cunnan_0.0.1-dev.26_darwin_amd64.tar.gz"
      sha256 "0157133f240dfa7164589ef7539cf52dcf7c472aa95c9493942edd25b30b1a5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.26/cunnan_0.0.1-dev.26_linux_arm64.tar.gz"
      sha256 "5ec23ba1858dc27d818493a78b4503a60c024956fc4b5f9f1e0bcba6a9c93cbb"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.26/cunnan_0.0.1-dev.26_linux_amd64.tar.gz"
      sha256 "aaa7995e582ae2753580c29bc59c2a9051d947ce0f6c97c56e66f35fdfaaee95"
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
