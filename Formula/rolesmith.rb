class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.78/rolesmith-0.1.78-macos-universal.tar.gz"
  sha256 "42b508342abcda1e9591e66133beec564cf0211fb1acabd54a2f49a1fa21b3bd"
  version "0.1.78"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
