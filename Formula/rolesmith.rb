class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.65/rolesmith-0.1.65-macos-universal.tar.gz"
  sha256 "5359c2a95824603e6533ae18530b42a3de09479a7b88a1670a305f3fe655d6ca"
  version "0.1.65"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
