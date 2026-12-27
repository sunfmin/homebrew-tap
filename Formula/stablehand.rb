class Stablehand < Formula
  # audience: agent
  # agent-when: Use when a task logs an agent engine account in or checks that it is (Claude Code, Codex, pi, Kimi Code, agy, Grok, dsh), hands a session an account's login, reads or reports an account's usage windows and limits, or picks which engine, model and account the next session starts on.
  desc "Logs agent engine accounts in, tracks their usage and picks the next one to use"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.169/stablehand-0.1.169-macos-universal.tar.gz"
  sha256 "afb2010b6221ecae8904c26fd215e392abfef10c68931265a5c30c957eeacc76"
  version "0.1.169"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
