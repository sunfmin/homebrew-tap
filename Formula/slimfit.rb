class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.80/slimfit-0.1.80-macos-universal.tar.gz"
  sha256 "fe8bd90d5c46ad1f97db8a512ef739ee836baada641416777c0271fabc613f81"
  version "0.1.80"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
