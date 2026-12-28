class Rolesmith < Formula
  # audience: agent
  # agent-when: Use when giving agents roles, working under a role, recording a lesson against one, or changing a role library.
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.157/rolesmith-0.1.157-macos-universal.tar.gz"
  sha256 "cd316f953ab05bc0a1f644bafe2fadae1ca991fd56b59106baa508456b202404"
  version "0.1.157"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
