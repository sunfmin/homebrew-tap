class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.134/slimfit-0.1.134-macos-universal.tar.gz"
  sha256 "52f968518b22a28813b50083d7c17b0d81750d23fc980762ba74c3fcd93ca8bb"
  version "0.1.134"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
