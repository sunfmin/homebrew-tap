class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.83/slimfit-0.1.83-macos-universal.tar.gz"
  sha256 "d7d65d6b9f2495c12c3a5a2e7afe296bdac392484ff66e716c2c7e50131b274d"
  version "0.1.83"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
