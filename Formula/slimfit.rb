class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.86/slimfit-0.1.86-macos-universal.tar.gz"
  sha256 "eff3624bf654955077a2335eff1d57729398d7ab6ca720755e3ffdf6100a7ed0"
  version "0.1.86"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
