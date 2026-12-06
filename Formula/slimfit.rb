class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.115/slimfit-0.1.115-macos-universal.tar.gz"
  sha256 "4f3f0efd110c8fbb1bbc9df0b18e7c129ca98d554477f5ddd888a1d36c868905"
  version "0.1.115"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
