class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.64/rolesmith-0.1.64-macos-universal.tar.gz"
  sha256 "fbe9454f7fc6888e608736d41cc7cda98a78e5474e4fd885390fc907846c0f68"
  version "0.1.64"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
