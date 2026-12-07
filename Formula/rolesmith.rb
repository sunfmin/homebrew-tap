class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.86/rolesmith-0.1.86-macos-universal.tar.gz"
  sha256 "b2dcb6fd589745e1be6f1ac135bffa60fa5c8dfb01b7e15334f04792783df2f4"
  version "0.1.86"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
