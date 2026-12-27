class Sesame < Formula
  # audience: agent
  # agent-when: Use when a task needs a SaaS API with no CLI of its own (Google, Slack, Notion, Jira, Figma), or a token for curl.
  desc "Signs in to SaaS APIs over OAuth and calls their REST endpoints"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.184/sesame-0.1.184-macos-universal.tar.gz"
  sha256 "b04387bcb9587c9625ef0b5625e3c161457e160ea91e170ba7f0193f9ce8acf4"
  version "0.1.184"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
