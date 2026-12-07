class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.87/rolesmith-0.1.87-macos-universal.tar.gz"
  sha256 "64dbe58b62d0cb11f19e240e3b4b8a497022d726c316ceb1d9f5e771f2ff1c2d"
  version "0.1.87"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
