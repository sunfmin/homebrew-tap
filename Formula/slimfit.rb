class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.165/slimfit-0.1.165-macos-universal.tar.gz"
  sha256 "a9395c97e184d5a384c26f508856c5f5978f3c83f8860e9e19a75edb922951c0"
  version "0.1.165"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
