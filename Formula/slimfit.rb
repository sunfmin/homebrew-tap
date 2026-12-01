class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.67/slimfit-0.1.67-macos-universal.tar.gz"
  sha256 "bee0ca9c6acb5b980f05c7f88f0a8d03d40dde686cac3e1c10b3e81523f8f1b8"
  version "0.1.67"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
