class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.85/rolesmith-0.1.85-macos-universal.tar.gz"
  sha256 "451c7b6d7db5784a6c60e6100e005307929a8458a3b760e0f33b919c4e8d843b"
  version "0.1.85"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
