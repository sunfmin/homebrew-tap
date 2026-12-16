class Sesame < Formula
  # audience: agent
  # agent-when: Use when a task needs a SaaS API that has no CLI of its own (Google, GitHub, Jira, Slack, Notion, Figma, Linear, HubSpot, or one you add), a token for curl, or connecting a platform sesame does not know yet; sesame signs in and calls its REST API with the stored token.
  desc "Signs in to SaaS APIs over OAuth and calls their REST endpoints"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.169/sesame-0.1.169-macos-universal.tar.gz"
  sha256 "b0d9d97b38f1e8e52c0265c801279ec7774bfc8c58eb16db96b48c6e21edd08a"
  version "0.1.169"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
