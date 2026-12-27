class Dockhand < Formula
  # audience: agent
  # agent-when: Use when showing the user a file, installing without sudo on a shared Mac, or diagnosing a slow Mac, network, Tailscale or Rex.
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.50/dockhand-0.1.50-macos-arm64.tar.gz"
  sha256 "0162500b13a194b65eb74c9047e421a964cbf631539a85041827696480511c16"
  version "0.1.50"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
