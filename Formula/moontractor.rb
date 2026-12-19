class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.17/moontractor-0.1.17-macos-arm64.tar.gz"
  sha256 "22ae9cb957673cb2f8b704bd8648e7a209100c94f3c8180d70e38a2fbc678fb2"
  version "0.1.17"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
