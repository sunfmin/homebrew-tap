class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.31/rolesmith-0.1.31-macos-universal.tar.gz"
  sha256 "84daced97ac37d70f914be0984eaf7a9b39b141684364a60e34407d3d4b252c7"
  version "0.1.31"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
