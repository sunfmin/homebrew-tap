class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.73/slimfit-0.1.73-macos-universal.tar.gz"
  sha256 "de0a2e72f887ec409ad5ea4a22159beb5e6a0b72c649e7b335c2a0b445c3ebd8"
  version "0.1.73"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
