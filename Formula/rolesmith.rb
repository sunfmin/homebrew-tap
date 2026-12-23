class Rolesmith < Formula
  # audience: agent
  # agent-when: Use when a task gives a project's or the user's coding agents roles (installs, syncs or checks the skills of a role from a git library), works under a role (its programs and credentials), records a lesson against a role, or distills lessons into a role or proposes a change to a role library.
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.150/rolesmith-0.1.150-macos-universal.tar.gz"
  sha256 "755ed7059ed18455aa168c2bfa6f706dafed9603bd2c8ba5f3bac2daeab401bb"
  version "0.1.150"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
