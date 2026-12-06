class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.61/rolesmith-0.1.61-macos-universal.tar.gz"
  sha256 "07c26c7e251c083eafec28f53f01bdf786933bbe3558ad0e7953e4f8c4f6eedf"
  version "0.1.61"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
