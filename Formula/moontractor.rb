class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.56/moontractor-0.1.56-macos-arm64.tar.gz"
  sha256 "dc5fa45417ca05a863b62fb79c6dcc0ea3f748273fe1e6d7dbde3c547476c2b0"
  version "0.1.56"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
