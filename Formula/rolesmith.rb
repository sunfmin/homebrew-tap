class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.54/rolesmith-0.1.54-macos-universal.tar.gz"
  sha256 "2bcc6e8e86d72f3255ee7c7b3499f9ae324e04c1194419c559ff8c7e9b634d3a"
  version "0.1.54"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
