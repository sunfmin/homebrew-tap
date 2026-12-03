class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.74/slimfit-0.1.74-macos-universal.tar.gz"
  sha256 "eeb392fc38246f27c94757b1d27a9c159efba3dd7a597319714be7cac91d474a"
  version "0.1.74"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
