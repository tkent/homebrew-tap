class CunnanDev < Formula
  desc "Knowledge in Open Knowledge Format (OKF) as a CLI and MCP server (development builds)"
  homepage "https://github.com/tkent/cunnan-releases"
  version "0.0.1-dev.22"
  license "Apache-2.0"

  conflicts_with "cunnan", because: "both install the cunnan binary"

  on_macos do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.22/cunnan_0.0.1-dev.22_darwin_arm64.tar.gz"
      sha256 "f498502624e78e3b7582c3376f1662f53f8349d1e5efec6cd0f6caf17e04d53e"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.22/cunnan_0.0.1-dev.22_darwin_amd64.tar.gz"
      sha256 "a7a87b0d2466363e61cc937376974934dc119e95003dbdd978f29cf9ddb69d8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.22/cunnan_0.0.1-dev.22_linux_arm64.tar.gz"
      sha256 "aac305f05ae0a47451968bf6e79af288f97568fbf4eca97657d35ed56348d68e"
    end
    on_intel do
      url "https://github.com/tkent/cunnan-releases/releases/download/v0.0.1-dev.22/cunnan_0.0.1-dev.22_linux_amd64.tar.gz"
      sha256 "42521203a6759816dc1a432c30357ec5f020231e0897a63d97113eae2ca70e64"
    end
  end

  def install
    bin.install "cunnan", "cunnan-signin"
  end

  def caveats
    <<~EOS
      Git-sourced bundles need git on your PATH (the system git is fine).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cunnan --version")
    assert_match version.to_s, shell_output("#{bin}/cunnan-signin --version")
  end
end
