class Sesame < Formula
  # audience: agent
  # agent-when: Use when a task needs a SaaS API with no CLI of its own (Google, Slack, Notion, Jira, Figma), or a token for curl.
  desc "Signs in to SaaS APIs over OAuth and calls their REST endpoints"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.186/sesame-0.1.186-macos-universal.tar.gz"
  sha256 "8fa040ee5c1c0d3d31f61d20d096f320faca5cc2d2e4a9c38f73b28b9a40e083"
  version "0.1.186"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
