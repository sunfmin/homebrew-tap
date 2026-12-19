class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.29/moontractor-0.1.29-macos-arm64.tar.gz"
  sha256 "d7d12b5e11dcb8310324f3dc2cba2ea7d2ae4318be9ff2414f7c4cb8d493c0f5"
  version "0.1.29"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
