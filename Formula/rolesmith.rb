class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.106/rolesmith-0.1.106-macos-universal.tar.gz"
  sha256 "d24005ee5381ca74abf407a551ce72fc7c0c1a0d48dd9d8d00f36860f3852e12"
  version "0.1.106"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
