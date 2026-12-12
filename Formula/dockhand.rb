class Dockhand < Formula
  desc "Operate Mac development hosts and Linux relays"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.0/dockhand-0.1.0-macos-arm64.tar.gz"
  sha256 "70985a1ef351603acfb26460f4a8adc4014bba04fd7cd929c2c8589cd421cb96"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
