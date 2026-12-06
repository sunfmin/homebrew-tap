class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.107/slimfit-0.1.107-macos-universal.tar.gz"
  sha256 "c778e2cc8dc41d960e778c78f4acb548e024ab5d54f64bbec0fbf81246ba72f6"
  version "0.1.107"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
