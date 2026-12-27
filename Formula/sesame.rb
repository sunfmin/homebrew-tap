class Sesame < Formula
  # audience: agent
  # agent-when: Use when a task needs a SaaS API with no CLI of its own (Google, Slack, Notion, Jira, Figma), or a token for curl.
  desc "Signs in to SaaS APIs over OAuth and calls their REST endpoints"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.185/sesame-0.1.185-macos-universal.tar.gz"
  sha256 "18f3e631c5fa93104dc39f2cde04e34a026bd8ed0829e3bf82c0626673f2c3dd"
  version "0.1.185"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
