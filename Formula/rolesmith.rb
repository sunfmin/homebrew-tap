class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.83/rolesmith-0.1.83-macos-universal.tar.gz"
  sha256 "0283fa98d30f102bdd279743ee0b6c00ed5cb9300f0c7118359b8bb0fa13f7e1"
  version "0.1.83"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
