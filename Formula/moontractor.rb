class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.74"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.74/moontractor-0.1.74-macos-arm64.tar.gz"
    sha256 "6aab389cec5be58fea2e8c782aec0b9241736fb0136a4f6dad4e6d956c2d3413"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.74/moontractor-0.1.74-linux-arm64.tar.gz"
      sha256 "df66d42b9bc9f16c1ec2cba84add5c2c80e10ee93ea88c69c20b3fe29d917929"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.74/moontractor-0.1.74-linux-x86_64.tar.gz"
      sha256 "4ed704d4f11baf47355aa95bf4dc74c4943811b3766f01662a0ddc8eba3f8a7b"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
