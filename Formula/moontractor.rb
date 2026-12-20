class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.34/moontractor-0.1.34-macos-arm64.tar.gz"
  sha256 "1b858a0d39a4bd0b99a8e269dde0542595f129b2b0211ba8f4f2b8e910b98b69"
  version "0.1.34"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
