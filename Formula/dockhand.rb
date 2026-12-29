class Dockhand < Formula
  # audience: agent
  # agent-when: Use when showing the user a file, installing without sudo on a shared Mac, or diagnosing a slow Mac, network, Tailscale or Rex.
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.53/dockhand-0.1.53-macos-arm64.tar.gz"
  sha256 "6806394053c892047c90ee7c7563e630461429f418648374a2351902174fdf5e"
  version "0.1.53"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
