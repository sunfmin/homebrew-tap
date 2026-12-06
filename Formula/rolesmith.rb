class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.68/rolesmith-0.1.68-macos-universal.tar.gz"
  sha256 "21bbd7620945b8b4b4f905c698c5360853aa147a243c0fb7bd3e242027b89f11"
  version "0.1.68"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
