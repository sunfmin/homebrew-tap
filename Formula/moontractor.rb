class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.65"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.65/moontractor-0.1.65-macos-arm64.tar.gz"
    sha256 "016a6a8781e5b06853b176e6dab7ef5faf62631a1f4f8a3deb48aa033de1cddc"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.65/moontractor-0.1.65-linux-arm64.tar.gz"
      sha256 "e3643359482efb6a6fd6da5a47beaf40d44ba452352beec41a786df05d53c2c2"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.65/moontractor-0.1.65-linux-x86_64.tar.gz"
      sha256 "f22475267eb7d7b5d148144f843c2dd9a28e698493f7cafc1bcb649350e84b1f"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
