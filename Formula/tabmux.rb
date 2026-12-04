class Tabmux < Formula
  desc "Save and restore terminal tabs, split panes, and coding-agent sessions"
  homepage "https://github.com/moaazsidat/tabmux"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/moaazsidat/tabmux/releases/download/v0.2.0/tabmux-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "3388dfb2ecf0bd3cd7e20b5e9a74a1c94f3204c2150900d73a33104568bbb5ca"
    end
    on_intel do
      url "https://github.com/moaazsidat/tabmux/releases/download/v0.2.0/tabmux-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "505ca55be32aa61ede82f5a3d10c07db1aa279f8b695dae3243f4845673b06dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/moaazsidat/tabmux/releases/download/v0.2.0/tabmux-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a300a6bff6d7be69974b7046f68fd6f25a1d85de06ffe5d700ccb2c27c5183af"
    end
    on_intel do
      url "https://github.com/moaazsidat/tabmux/releases/download/v0.2.0/tabmux-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2b83b433a3e729adf435f78a6418a2a71ffc85c1c1bc7894aee639979f7cdc34"
    end
  end

  def install
    bin.install "tabmux"
  end

  def caveats
    <<~EOS
      To save every hour:
        tabmux timer install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tabmux --version")
    ENV["TABMUX_STATE_DIR"] = testpath
    assert_match "no snapshots yet", shell_output("#{bin}/tabmux ls")
  end
end
