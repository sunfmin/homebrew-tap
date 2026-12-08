class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.157/slimfit-0.1.157-macos-universal.tar.gz"
  sha256 "ba6a20b074c5f8f2947c2d447f72a336d0fccfafcd0db776f07788cdadf83466"
  version "0.1.157"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
