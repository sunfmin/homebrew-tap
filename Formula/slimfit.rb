class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.71/slimfit-0.1.71-macos-universal.tar.gz"
  sha256 "0be834de890bc24d79fb3101fbd2413be95d21ce5acbc6324ee943a381c82050"
  version "0.1.71"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
