class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.69"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.69/moontractor-0.1.69-macos-arm64.tar.gz"
    sha256 "086cbc076bfdcbf5a26fc19708744b1501989964392fa1df84d47cf31ee605b1"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.69/moontractor-0.1.69-linux-arm64.tar.gz"
      sha256 "25588057279320e433eb229c80fd4d917e4c0dad1272807380141b6a7d7144fd"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.69/moontractor-0.1.69-linux-x86_64.tar.gz"
      sha256 "898fb95581d7cafe66892568fb533fbbf6a723862ca18a5384f82dad53f64a3a"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
