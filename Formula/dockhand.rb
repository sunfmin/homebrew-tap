class Dockhand < Formula
  desc "Operate Mac development hosts and Linux relays"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.3/dockhand-0.1.3-macos-arm64.tar.gz"
  sha256 "adef0c5b8fb50e7c8ddb4b3f29cdf472758927d8fcb3d63dd697b6f0e1081eba"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
