class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.76"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.76/moontractor-0.1.76-macos-arm64.tar.gz"
    sha256 "7bda5b4b1f9217bf2d945d25e41e9d5d95ed9a01d3def6cfa7bba627c35dbe5a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.76/moontractor-0.1.76-linux-arm64.tar.gz"
      sha256 "ff275afb672d66154f38595f97352c91d2c5b5ed2c213ed4efac7417651fd4e0"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.76/moontractor-0.1.76-linux-x86_64.tar.gz"
      sha256 "4b449c7858ca874c894781994822a217e3b431b58fffedc7af963884f49635bf"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
