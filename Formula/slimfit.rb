class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.179/slimfit-0.1.179-macos-universal.tar.gz"
  sha256 "44b2e710fbf4e639772501fda1bd2a9c6033f06af1529202464ccce0f477ad31"
  version "0.1.179"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
