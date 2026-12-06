class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.113/slimfit-0.1.113-macos-universal.tar.gz"
  sha256 "1acd69f7d4723f9dec946b8ebc72fcca9210c22d2f550076d0225f9278b14d53"
  version "0.1.113"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
