class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.178/slimfit-0.1.178-macos-universal.tar.gz"
  sha256 "d89c45b84ef9c543d1122151725d0b57195bb7de14a67a125bb3feeb0c26ee95"
  version "0.1.178"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
