class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.168/slimfit-0.1.168-macos-universal.tar.gz"
  sha256 "e5719ea94b92ce1e72b3608fae666f26a75937732351cd0bf75de4b335ae2d40"
  version "0.1.168"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
