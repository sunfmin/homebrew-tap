class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.129/slimfit-0.1.129-macos-universal.tar.gz"
  sha256 "e5b82e43475583fe598df685104d19b3a1da546eb9b4a476f3d70c22459de441"
  version "0.1.129"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
