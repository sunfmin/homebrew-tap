class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.95/rolesmith-0.1.95-macos-universal.tar.gz"
  sha256 "511ab3f0fb9de863dd9173dabebfe73d8d4f8d567cf44e26146b2e8a5920bcb4"
  version "0.1.95"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
