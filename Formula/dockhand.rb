class Dockhand < Formula
  # audience: agent
  desc "Onboards Mac dev hosts and Linux relays, and diagnoses Tailscale and Rex paths"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.6/dockhand-0.1.6-macos-arm64.tar.gz"
  sha256 "32e31241a1b5aa9a4532ec0485a12a998a1843bf8708c24cf53aac33c0fa9375"
  version "0.1.6"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
