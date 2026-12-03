class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.75/slimfit-0.1.75-macos-universal.tar.gz"
  sha256 "c747bd12027663aced9f666c02d241c7de2e23638f3d9cf0867c9ab76c2b8aca"
  version "0.1.75"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
