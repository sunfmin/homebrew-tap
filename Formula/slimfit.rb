class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.170/slimfit-0.1.170-macos-universal.tar.gz"
  sha256 "6d9ba592f78424eae623021054ead1109f21b16223f4cc8acd9df665791328ce"
  version "0.1.170"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
