class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.33/rolesmith-0.1.33-macos-universal.tar.gz"
  sha256 "b41f93ea39ac56578883a705b4030422ff4bddeb4b9d5df29302d974fc8576df"
  version "0.1.33"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
