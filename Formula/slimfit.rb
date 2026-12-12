class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.175/slimfit-0.1.175-macos-universal.tar.gz"
  sha256 "cf1b8c54a98d7d3e715bb3b2c36f31b3adf2c9cbec8aa59677b37ce16b29abbf"
  version "0.1.175"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
