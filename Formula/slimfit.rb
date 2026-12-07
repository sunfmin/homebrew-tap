class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.141/slimfit-0.1.141-macos-universal.tar.gz"
  sha256 "b633dad62fff54c966753d4f996547b460b51b227d8c46a1dfcd9d43486e1aab"
  version "0.1.141"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
