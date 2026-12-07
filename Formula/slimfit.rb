class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.140/slimfit-0.1.140-macos-universal.tar.gz"
  sha256 "bf193ed063d3c4f7851b19388165b3befacc5030e53bac96f71392e00e4dc81c"
  version "0.1.140"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
