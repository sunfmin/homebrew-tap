class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.205/slimfit-0.1.205-macos-universal.tar.gz"
  sha256 "f35d882b9a0cd000f0fe3a7e2be704463490d79c036487b921dc6d87de3b3d05"
  version "0.1.205"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
