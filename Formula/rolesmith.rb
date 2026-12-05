class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.57/rolesmith-0.1.57-macos-universal.tar.gz"
  sha256 "7e85871aa66b2d10e54ff6b1db137837321a29dade3653002946dba3722b45e0"
  version "0.1.57"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
