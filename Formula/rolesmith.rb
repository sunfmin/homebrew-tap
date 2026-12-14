class Rolesmith < Formula
  # audience: agent
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.122/rolesmith-0.1.122-macos-universal.tar.gz"
  sha256 "7cfe75a17fad13ba3791f4d38dc8d4cc0d4ccce4789412d40f722f1238ba9007"
  version "0.1.122"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
