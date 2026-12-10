class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.104/rolesmith-0.1.104-macos-universal.tar.gz"
  sha256 "41822ae8d386a638c328065816422ac0ccc2473527197d8ab7aa9703ff8917d1"
  version "0.1.104"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
