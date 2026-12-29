class Dockhand < Formula
  # audience: agent
  # agent-when: Use when showing the user a file, installing without sudo on a shared Mac, or diagnosing a slow Mac, network, Tailscale or Rex.
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.52/dockhand-0.1.52-macos-arm64.tar.gz"
  sha256 "5f2a7fd679fdeb6240f032a32b68c73b33d45c77c70df40f2ad154a332d186f7"
  version "0.1.52"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
