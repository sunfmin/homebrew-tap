class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.64"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.64/moontractor-0.1.64-macos-arm64.tar.gz"
    sha256 "3015a443ce7b55eb184e887419b76f5d47d6f289056eeb16b9255bc67d5d2311"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.64/moontractor-0.1.64-linux-arm64.tar.gz"
      sha256 "a19b314ef153c0fb0088433a0ac1b2c5d61ae4d09a083ce54c808c84c5edc31b"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.64/moontractor-0.1.64-linux-x86_64.tar.gz"
      sha256 "db57769ab5b49512507fd0b6edaa24576aa9173fabdb6195d8b1613e15dedaa6"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
