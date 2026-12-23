class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.68"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.68/moontractor-0.1.68-macos-arm64.tar.gz"
    sha256 "c3b94ce8a684ed75bfd1b8b3a3efbefc8ce4161b813b0953f863eb63b0856295"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.68/moontractor-0.1.68-linux-arm64.tar.gz"
      sha256 "763d46a9dde16b3a8434fb8453234597ad99fa22b111d3951668ebce33a13967"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.68/moontractor-0.1.68-linux-x86_64.tar.gz"
      sha256 "224212f5e88f3c5ba8dd811a6f0fe7204f8b6ccc75ba8288a7e5769a5354e2e9"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
