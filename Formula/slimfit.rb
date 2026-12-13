class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.185/slimfit-0.1.185-macos-universal.tar.gz"
  sha256 "87e5a1825f8ac0f5021823acf252bac94dbfb2e97e5c9d57aff5f8e57e7773ef"
  version "0.1.185"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
