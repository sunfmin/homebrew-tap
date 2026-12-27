class Rolesmith < Formula
  # audience: agent
  # agent-when: Use when giving agents roles, working under a role, recording a lesson against one, or changing a role library.
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.156/rolesmith-0.1.156-macos-universal.tar.gz"
  sha256 "d87f93a3cdff9b677d891da7805aa8dfd6784338ed28f14d3c16ddba29c95adc"
  version "0.1.156"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
