class Dockhand < Formula
  # audience: agent
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.10/dockhand-0.1.10-macos-arm64.tar.gz"
  sha256 "25413a08bf2e875d03342133aa29f2828f93670bbe9123f9d51f8725c16aeeb3"
  version "0.1.10"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
