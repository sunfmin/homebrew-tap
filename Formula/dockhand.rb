class Dockhand < Formula
  # audience: agent
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.8/dockhand-0.1.8-macos-arm64.tar.gz"
  sha256 "dbc3a67c0da3114c084b53ae5dbc0dd85b6238a81a7af14ad002b8b10e6518e5"
  version "0.1.8"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
