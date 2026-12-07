class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.123/slimfit-0.1.123-macos-universal.tar.gz"
  sha256 "b5d1cf97e5a050415df7256788606f36d4e4b61cbdaabe6b171f3cddee9b2824"
  version "0.1.123"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
