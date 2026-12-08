class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.149/slimfit-0.1.149-macos-universal.tar.gz"
  sha256 "f15a37264c2d37ea72ea3a9ea483a788a4395fa86f2c04cc2bc9456037140a0c"
  version "0.1.149"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
