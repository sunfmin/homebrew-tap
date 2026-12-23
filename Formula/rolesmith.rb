class Rolesmith < Formula
  # audience: agent
  # agent-when: Use when a task gives a project's or the user's coding agents roles (installs, syncs or checks the skills of a role from a git library), works under a role (its programs and credentials), records a lesson against a role, or distills lessons into a role or proposes a change to a role library.
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.151/rolesmith-0.1.151-macos-universal.tar.gz"
  sha256 "c24c627289d53e760dd9fb29f6c6a756a6141fe3715d4f03fdb3100b46229ed9"
  version "0.1.151"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
