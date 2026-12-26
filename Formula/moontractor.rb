class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.78"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.78/moontractor-0.1.78-macos-arm64.tar.gz"
    sha256 "018568eebd891c1c29d46e2e076c29c9ad5b80f2dde24e1ff91101887d88799d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.78/moontractor-0.1.78-linux-arm64.tar.gz"
      sha256 "0d09de73a871c8e3f31ec07c71496aef0387cd39e2e36405f08e53d7ff52eece"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.78/moontractor-0.1.78-linux-x86_64.tar.gz"
      sha256 "c7d7f4125a374f6332bba33c3f2528a3c4d002617dc474679347c72f6719d13d"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
