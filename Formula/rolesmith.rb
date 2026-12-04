class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.39/rolesmith-0.1.39-macos-universal.tar.gz"
  sha256 "14180026ccb70e80a4d6cf9824075978fc97e29a70a36027657a3ed55511687a"
  version "0.1.39"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
