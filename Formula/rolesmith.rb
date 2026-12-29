class Rolesmith < Formula
  # audience: agent
  # agent-when: Use when giving agents roles, working under a role, recording a lesson against one, or changing a role library.
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.159/rolesmith-0.1.159-macos-universal.tar.gz"
  sha256 "626f2af956d05b87a9a0c5bfd1d4bbd6a4c9921e04e89be1e937533e9485033f"
  version "0.1.159"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
