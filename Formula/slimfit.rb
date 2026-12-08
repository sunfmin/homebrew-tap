class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.158/slimfit-0.1.158-macos-universal.tar.gz"
  sha256 "5b3d3c8d9abadbae891fe023a03176edf0aebfe210b312a3d6000b4344eecf2c"
  version "0.1.158"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
