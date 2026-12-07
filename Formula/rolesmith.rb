class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.82/rolesmith-0.1.82-macos-universal.tar.gz"
  sha256 "122055c6b0289ca07b70a1f66e7a3e40bc4833aba71223b6ae6c80c4549c6f3f"
  version "0.1.82"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
