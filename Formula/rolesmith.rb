class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.70/rolesmith-0.1.70-macos-universal.tar.gz"
  sha256 "4601d0a5b594ee45919d260e3b62ed61a0311b4bb766a63fc2209f713ccfd02a"
  version "0.1.70"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
