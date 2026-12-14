class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.196/slimfit-0.1.196-macos-universal.tar.gz"
  sha256 "101a2c7b68b414f07d627827fc257d6303486e24a331bee5f868fd7767a4bff9"
  version "0.1.196"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
