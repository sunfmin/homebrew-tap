class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.75"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.75/moontractor-0.1.75-macos-arm64.tar.gz"
    sha256 "3300083a745cb3335034ea5314bad227084f087a43812c1720deec6c17bbc7a6"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.75/moontractor-0.1.75-linux-arm64.tar.gz"
      sha256 "a5837f181547ab97452a3b62eb2471580c60cbef5a73ad0c9c707310dfb19d73"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.75/moontractor-0.1.75-linux-x86_64.tar.gz"
      sha256 "56afc1b4db2cd15cd7a7b7abda14f0b14476b9b674b15a0de635e412b9ffaf16"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
