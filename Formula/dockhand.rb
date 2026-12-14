class Dockhand < Formula
  # audience: agent
  # agent-when: Use when asked to check a Mac’s network speed or find out why it feels slow (Mac Studio 网速慢), diagnose Tailscale or Rex paths across networks, onboard a Mac development host or Linux relay, protect active work, add or roll back relays, migrate employees or hand verified results to Factorium.
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.13/dockhand-0.1.13-macos-arm64.tar.gz"
  sha256 "23b483faf9f09be660ae9343819b364c4a481fded04c8da0d6cc8c5e3af24e21"
  version "0.1.13"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
