class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.138/slimfit-0.1.138-macos-universal.tar.gz"
  sha256 "f9b9b756658c12e087f0b1579726208553167da1389d49fdbcde59013e03e714"
  version "0.1.138"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
