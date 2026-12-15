class Sesame < Formula
  # audience: agent
  # agent-when: Use when a task needs a SaaS API that has no CLI of its own (Google, GitHub, Jira, Slack, Notion, Figma, Linear, HubSpot, or one you add), a token for curl, or connecting a platform sesame does not know yet; sesame signs in and calls its REST API with the stored token.
  desc "Signs in to SaaS APIs over OAuth and calls their REST endpoints"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.163/sesame-0.1.163-macos-universal.tar.gz"
  sha256 "82a8f40ab1ed0b50d5609d8d4e9865bf53c4bd00dff3446596d57441264c9f3f"
  version "0.1.163"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
