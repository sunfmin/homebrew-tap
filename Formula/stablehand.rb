class Stablehand < Formula
  # audience: agent
  # agent-when: Use when a task logs an agent engine account in or checks that it is (Claude Code, Codex, pi, Kimi Code, agy, Grok, dsh), hands a session an account's login, reads or reports an account's usage windows and limits, or picks which engine, model and account the next session starts on.
  desc "Logs agent engine accounts in, tracks their usage and picks the next one to use"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.167/stablehand-0.1.167-macos-universal.tar.gz"
  sha256 "51d08a0ca3ad8fb46fecb397bb93bde1d4f6b67400f3113ec753d38dd4e55b56"
  version "0.1.167"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
