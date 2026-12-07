class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.143/slimfit-0.1.143-macos-universal.tar.gz"
  sha256 "8d35234aaf273f55e218c2da43b8ad3ceeb82cc1564dc50bdbaa066ed7f90110"
  version "0.1.143"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
