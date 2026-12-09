class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.161/slimfit-0.1.161-macos-universal.tar.gz"
  sha256 "7ed575f74b1cc8bff3c38c608224f7d374499ede8e8155036a04ed9eac1d4628"
  version "0.1.161"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
