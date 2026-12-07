class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.80/rolesmith-0.1.80-macos-universal.tar.gz"
  sha256 "98ca37f61a0bccae5086d550ac0c97d5f789a2fe425f50affe3dcf4a77d9e353"
  version "0.1.80"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
