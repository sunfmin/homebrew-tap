class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.168/slimfit-0.1.168-macos-universal.tar.gz"
  sha256 "fcfb722115e4509bb3494c768018cfac342d0309651228cc406f68e3ac68139d"
  version "0.1.168"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
