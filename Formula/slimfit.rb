class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.147/slimfit-0.1.147-macos-universal.tar.gz"
  sha256 "00b5d196b77736939bbf37fa686268167991ab6bcaf782991196562d9dcc41f4"
  version "0.1.147"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
