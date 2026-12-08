class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.97/rolesmith-0.1.97-macos-universal.tar.gz"
  sha256 "8fc8dfd4dee6f6b132a4d98ad935e626c87d5b68c0945b5a3f952a3213857f13"
  version "0.1.97"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
