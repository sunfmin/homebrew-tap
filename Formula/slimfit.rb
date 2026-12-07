class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.146/slimfit-0.1.146-macos-universal.tar.gz"
  sha256 "ff147b6440a5f1f96d88f7882efeb194e089e6c3c5c9c207ecec799b3793a6b9"
  version "0.1.146"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
