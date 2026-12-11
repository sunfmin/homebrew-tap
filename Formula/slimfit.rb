class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.173/slimfit-0.1.173-macos-universal.tar.gz"
  sha256 "0cc92c9114ee7e28273dfc1fcb18ceb76b825074fabc7f033ff956d8286573dc"
  version "0.1.173"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
