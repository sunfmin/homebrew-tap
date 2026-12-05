class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.88/slimfit-0.1.88-macos-universal.tar.gz"
  sha256 "08a57814a82a600abc276a142e7d7521c6e9a520bfa7d49e878f9b0a9bdc3d22"
  version "0.1.88"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
