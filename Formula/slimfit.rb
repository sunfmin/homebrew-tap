class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.128/slimfit-0.1.128-macos-universal.tar.gz"
  sha256 "b81b6cc52dcf2004a3d0605fce291df79b43b99ef097df6953917f388edb13ec"
  version "0.1.128"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
