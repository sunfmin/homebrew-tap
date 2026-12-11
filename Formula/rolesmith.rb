class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.110/rolesmith-0.1.110-macos-universal.tar.gz"
  sha256 "d8aa990f7ad36f0be675d17babec02c5c4398eef6247c70839204f07019faab9"
  version "0.1.110"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
