class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.67/rolesmith-0.1.67-macos-universal.tar.gz"
  sha256 "d93b5a490e435a3b0db8a12ba0eacebacc97599a057f220b9f6f1b95806665ed"
  version "0.1.67"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
