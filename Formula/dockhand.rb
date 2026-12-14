class Dockhand < Formula
  desc "Operate Mac development hosts and Linux relays"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.4/dockhand-0.1.4-macos-arm64.tar.gz"
  sha256 "c8f886a19c7ca32b11975469e4f07751e9c3bd978cb4ca2e7dd706f97f44e7ee"
  version "0.1.4"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
