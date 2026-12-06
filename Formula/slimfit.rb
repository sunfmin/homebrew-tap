class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.114/slimfit-0.1.114-macos-universal.tar.gz"
  sha256 "4eb9086110032fa65e889e2bd9692d2c52747461421ee2d1c11de440bbd9f42d"
  version "0.1.114"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
