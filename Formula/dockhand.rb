class Dockhand < Formula
  # audience: agent
  # agent-when: Use when dockhand is named, or when asked to check a Mac’s network speed or why a Mac or network became slow (Mac Studio 网速慢、网络变慢), diagnose Tailscale or Rex paths across networks, onboard a Mac dev host or Linux relay, protect active work, add or roll back relays, migrate employees or hand verified results to Factorium. On shared Macs use before desktop or clipboard access, showing files or localhost pages through Rex, installing or upgrading private Homebrew and runtimes without sudo, fixing PATH, managing personal proxies or authorized return SSH.
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.47/dockhand-0.1.47-macos-arm64.tar.gz"
  sha256 "2801f467056af600ca79a38e77f230ab584f73d3e964246a214a816de6e01056"
  version "0.1.47"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
