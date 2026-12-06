class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.106/slimfit-0.1.106-macos-universal.tar.gz"
  sha256 "08a31a2ba82ab825c8593dbb08c8035796a95cc9621620a04d1bfca8db7f133a"
  version "0.1.106"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
