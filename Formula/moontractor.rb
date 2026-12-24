class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.73"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.73/moontractor-0.1.73-macos-arm64.tar.gz"
    sha256 "9ba6c8ee933652d510649486125c9b7cca9c83b9b7d892c6fdec365e518b4e2a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.73/moontractor-0.1.73-linux-arm64.tar.gz"
      sha256 "758e716281dd9bcca1f10236d06f4ee6afebef2c870507e2518b11a7181cd2f7"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.73/moontractor-0.1.73-linux-x86_64.tar.gz"
      sha256 "74a61762cf1055a8665ae23aa21cd2806c315aa4939efb744a3b04b83929c257"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
