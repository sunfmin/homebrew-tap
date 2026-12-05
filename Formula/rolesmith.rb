class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.44/rolesmith-0.1.44-macos-universal.tar.gz"
  sha256 "127e70137fb93b36e1e8bd9e9dac9ca0e380e8f268f7dd80d51a1df01475f5ba"
  version "0.1.44"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
