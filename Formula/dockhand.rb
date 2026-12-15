class Dockhand < Formula
  # audience: agent
  # agent-when: Use when asked to check a Mac’s network speed or find out why it feels slow (Mac Studio 网速慢), diagnose Tailscale or Rex paths across networks, onboard a Mac development host or Linux relay, protect active work, add or roll back relays, migrate employees or hand verified results to Factorium. On shared Macs use before desktop or clipboard access, showing files or localhost pages through Rex, installing or upgrading private Homebrew and runtimes without sudo, fixing PATH, managing personal proxies or arranging authorized return SSH.
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.15/dockhand-0.1.15-macos-arm64.tar.gz"
  sha256 "93b42d3142c9eaf33eafc9033f714a21fe71f361960a70f35eb3f314a280e800"
  version "0.1.15"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
