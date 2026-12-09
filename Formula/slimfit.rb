class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.164/slimfit-0.1.164-macos-universal.tar.gz"
  sha256 "8b84eb060e2a0e7cbe4f72783687fe27e9f583a0c7cb0bfe8c5fdb4dd1233124"
  version "0.1.164"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
