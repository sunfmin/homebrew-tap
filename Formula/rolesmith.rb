class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.91/rolesmith-0.1.91-macos-universal.tar.gz"
  sha256 "8d8b5c094db676411726d6c71190f270dc6e92a586aee2e1f7864170a3ee251b"
  version "0.1.91"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
