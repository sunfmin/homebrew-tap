class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.72/slimfit-0.1.72-macos-universal.tar.gz"
  sha256 "e543679746c0b4750a261f32f8525e65c87806c61bbe74165cbbd181a7438114"
  version "0.1.72"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
