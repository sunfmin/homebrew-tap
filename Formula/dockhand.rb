class Dockhand < Formula
  # audience: agent
  # agent-when: Use when showing the user a file, installing without sudo on a shared Mac, or diagnosing a slow Mac, network, Tailscale or Rex.
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.51/dockhand-0.1.51-macos-arm64.tar.gz"
  sha256 "d8b130be88aa1c07a05ce1b16a263c1b0bbc9313fa37ba1e5e95819a84c96679"
  version "0.1.51"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
