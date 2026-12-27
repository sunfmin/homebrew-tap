class Stablehand < Formula
  # audience: agent
  # agent-when: Use when logging an agent engine account in, reading its quota, or picking which engine, model and account to start.
  desc "Logs agent engine accounts in, tracks their usage and picks the next one to use"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.171/stablehand-0.1.171-macos-universal.tar.gz"
  sha256 "2202977413de43a1787478c12bef1850a95f448578bbb9175f7bff5fb054cd7d"
  version "0.1.171"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
