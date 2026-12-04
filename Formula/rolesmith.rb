class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.41/rolesmith-0.1.41-macos-universal.tar.gz"
  sha256 "b28b7e71dba7337a7c2c8414c5506a85091ba4b181c5a0e07279e7fb178f529d"
  version "0.1.41"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
