class Rolesmith < Formula
  # audience: agent
  # agent-when: Use when giving agents roles, working under a role, recording a lesson against one, or changing a role library.
  desc "Installs roles from git libraries into any coding agent and keeps them current"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.155/rolesmith-0.1.155-macos-universal.tar.gz"
  sha256 "d7cf10996647724646afe73870a15e6019d5c1da9c34012995ac2e5070987330"
  version "0.1.155"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
