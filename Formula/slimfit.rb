class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.102/slimfit-0.1.102-macos-universal.tar.gz"
  sha256 "2265f887d1fadce3e76502f522373ad18db4622ef72a0f20ba082fccd0bbe0d9"
  version "0.1.102"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
