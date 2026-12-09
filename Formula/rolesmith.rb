class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.101/rolesmith-0.1.101-macos-universal.tar.gz"
  sha256 "5a335b01f02c415ce4ce57a42bf4b9d57874423dc9c7f9e33b81db6817640b6b"
  version "0.1.101"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
