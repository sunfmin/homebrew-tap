class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.92/slimfit-0.1.92-macos-universal.tar.gz"
  sha256 "071f48932b2c1837ed68a551e2e8412c3cf957ba013fa99087bef90a22b2edbe"
  version "0.1.92"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
