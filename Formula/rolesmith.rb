class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.53/rolesmith-0.1.53-macos-universal.tar.gz"
  sha256 "9f1f69a0657a6999107852740a8a6d2330b6ab93f2bf722abbd1367911a24949"
  version "0.1.53"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
