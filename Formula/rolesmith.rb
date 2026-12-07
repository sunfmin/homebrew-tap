class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.90/rolesmith-0.1.90-macos-universal.tar.gz"
  sha256 "98c78571447031d0c2970ed1f34d02a6f14334dd82b306fef247f6b3bd9e7946"
  version "0.1.90"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
