class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.119/rolesmith-0.1.119-macos-universal.tar.gz"
  sha256 "b1490e6457136c4968d59d428c9da51d0482ae5cbe594a41451a4cf888c66485"
  version "0.1.119"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
