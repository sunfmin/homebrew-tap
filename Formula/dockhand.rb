class Dockhand < Formula
  # audience: agent
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.5/dockhand-0.1.5-macos-arm64.tar.gz"
  sha256 "2016c0c542c2480be70ed3a8208c214171f4fb8ccacc32743cf14ffd1800a23c"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
