class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.81/rolesmith-0.1.81-macos-universal.tar.gz"
  sha256 "53a53b758292f541a48cd312472ed266cd4574d9a19beae5a66fd0425012117f"
  version "0.1.81"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
