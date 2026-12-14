class Dockhand < Formula
  # audience: agent
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.7/dockhand-0.1.7-macos-arm64.tar.gz"
  sha256 "1bb88b24fa7ca20aaafc4d1b894465ebf21813066f96bbae50d31b7abd6827d2"
  version "0.1.7"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
