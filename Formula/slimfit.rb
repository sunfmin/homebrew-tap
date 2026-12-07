class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.137/slimfit-0.1.137-macos-universal.tar.gz"
  sha256 "0c4ce4d3359ca368f438d61b733b3e1491a82d80583811bab7af8d5cb95654fa"
  version "0.1.137"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
