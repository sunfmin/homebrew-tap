class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.112/rolesmith-0.1.112-macos-universal.tar.gz"
  sha256 "b91a202123c12edd5ccefeb5c3164149f8b2efc4f1ff0811211a262b03201c48"
  version "0.1.112"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
