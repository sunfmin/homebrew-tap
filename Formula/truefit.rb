# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.55/truefit-0.1.55-macos-universal.tar.gz"
  sha256 "7ef0d7cdde3d590937c565d9f54cee5896f254aa157ea9c831492126217dcb26"
  version "0.1.55"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
