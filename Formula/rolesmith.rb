class Rolesmith < Formula
  # audience: agent
  # agent-when: Use when giving agents roles, working under a role, recording a lesson against one, or changing a role library.
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.158/rolesmith-0.1.158-macos-universal.tar.gz"
  sha256 "1215a446064df9d289daa89e0a038cf7546b2df21c6efba6988670a09ec9b643"
  version "0.1.158"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
