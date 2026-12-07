class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.79/rolesmith-0.1.79-macos-universal.tar.gz"
  sha256 "3edfba27d4dd03531e6bcda4c3185c334eac114115fc74ebbbf2ac12a32f1b9e"
  version "0.1.79"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
