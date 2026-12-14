class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.195/slimfit-0.1.195-macos-universal.tar.gz"
  sha256 "1df9ef1a28a4defcbce309f9726e31c7c3ce873317fb9c558199c6c88248cf08"
  version "0.1.195"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
