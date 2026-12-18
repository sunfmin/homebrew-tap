class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.6/moontractor-0.1.6-macos-arm64.tar.gz"
  sha256 "89386baf2e1c3c3762b7465e9f928297c94ec3e3e15d76740f7c85f5fcdd2c41"
  version "0.1.6"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
