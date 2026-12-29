class Sesame < Formula
  # audience: agent
  # agent-when: Use when a task needs a SaaS API with no CLI of its own (Google, Slack, Notion, Jira, Figma), or a token for curl.
  desc "Signs in to SaaS APIs over OAuth and calls their REST endpoints"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.187/sesame-0.1.187-macos-universal.tar.gz"
  sha256 "eba6da68bb9bb015e9aa424fc15f77f7f4ed1fc092e6a67444916893e0e894e8"
  version "0.1.187"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
