class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.35/rolesmith-0.1.35-macos-universal.tar.gz"
  sha256 "1e3eb75a35c46fea3b83dffae0b7129c18ec4e2ced7a7634194153a1bdd8fd0b"
  version "0.1.35"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
