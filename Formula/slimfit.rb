class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.109/slimfit-0.1.109-macos-universal.tar.gz"
  sha256 "ad5f82c1c15987df425abaefedd5ff4f9978ca1ece241a09e9f8094b22dd62b6"
  version "0.1.109"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
