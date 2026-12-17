class TrotCli < Formula
  # audience: agent
  # agent-when: Use when a task asks to explore a product's flows, record replayable flows and their findings, or replay them before a release: trot-cli is the tool for flow-regression QA in one worktree.
  desc "Explores, records and replays a product's flows for regression QA"
  homepage "https://github.com/sunfmin/trot-cli"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/trot-cli-v0.1.34/trot-cli-0.1.34-macos-arm64.tar.gz"
  sha256 "a561355053a964c08aa12f9b164ce1b64d6dd2fa4f055a3366a8e9b136d78bca"
  version "0.1.34"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "trot-cli"
  end

  test do
    assert_equal "trot-cli #{version}", shell_output("#{bin}/trot-cli --version").strip
  end
end
