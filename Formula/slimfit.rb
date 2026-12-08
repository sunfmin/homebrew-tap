class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.148/slimfit-0.1.148-macos-universal.tar.gz"
  sha256 "d0a812d62440e7cc2314a777c8c9f1537ac000f6c33ca0bfe1951568eadbc585"
  version "0.1.148"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
