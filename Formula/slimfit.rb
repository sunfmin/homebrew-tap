class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.204/slimfit-0.1.204-macos-universal.tar.gz"
  sha256 "3d283f617985d988c610d153276c8ba4325c184bcc56172f5a32aac54a50687d"
  version "0.1.204"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
