class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.109/rolesmith-0.1.109-macos-universal.tar.gz"
  sha256 "bdb42b31bca40a135d29f54906ad31c833269e1ba01bd62063eb0213f8b0079a"
  version "0.1.109"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
