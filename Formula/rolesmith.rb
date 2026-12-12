class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.118/rolesmith-0.1.118-macos-universal.tar.gz"
  sha256 "411ea1b94ca14bef6c44b43a68992807068a0e66841856428e8201d9ab6e1324"
  version "0.1.118"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
