class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.66"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.66/moontractor-0.1.66-macos-arm64.tar.gz"
    sha256 "f6438aea5e943535be854ef56e14592168081af6e0d4446e8d92ab1c733c6bc6"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.66/moontractor-0.1.66-linux-arm64.tar.gz"
      sha256 "90f0bb72df95cebd3610bab27bb696395651b0768b547238ddc1a8dc59351639"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.66/moontractor-0.1.66-linux-x86_64.tar.gz"
      sha256 "6a3b4abf9bdd80d97c15403e2fd9932287aac472d66e587ff74e50aad8c74760"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
