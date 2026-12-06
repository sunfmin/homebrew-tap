class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.58/rolesmith-0.1.58-macos-universal.tar.gz"
  sha256 "d9556f4cc3752f647bde16b32bfc717753976316a21c06337124537555396a3d"
  version "0.1.58"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
