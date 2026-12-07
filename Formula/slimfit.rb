class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.126/slimfit-0.1.126-macos-universal.tar.gz"
  sha256 "6df7bde285ede5ed92a661a207824ce340e0e83d8a8f363cf40c4a7c3d137af9"
  version "0.1.126"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
