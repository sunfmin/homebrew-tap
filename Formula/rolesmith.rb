class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.89/rolesmith-0.1.89-macos-universal.tar.gz"
  sha256 "9471a5b7ebde73dffdf1a0adf2daedda61199e975ab94f3a2d49b27ef1e4c951"
  version "0.1.89"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
