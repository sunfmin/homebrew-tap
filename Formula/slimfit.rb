class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.145/slimfit-0.1.145-macos-universal.tar.gz"
  sha256 "a28885d237e4ac9f35ed950df105fb88265586661f9429729968e475108c6b1b"
  version "0.1.145"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
