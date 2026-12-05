class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.50/rolesmith-0.1.50-macos-universal.tar.gz"
  sha256 "6c12db3c43e57a302be4246154bc7ba23d82d95402d9b78e7438cb6672af265c"
  version "0.1.50"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
