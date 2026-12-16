class Rolesmith < Formula
  # audience: agent
  # agent-when: Use when a task gives a project's or the user's coding agents roles (installs, syncs or checks the skills of a role from a git library), works under a role (its programs and credentials), records a lesson against a role, or distills lessons into a role or proposes a change to a role library.
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.137/rolesmith-0.1.137-macos-universal.tar.gz"
  sha256 "e18a3f15eb7ac8b61f2ef4e343728524edf8ad2566d14a61106275ac8b816b3a"
  version "0.1.137"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
