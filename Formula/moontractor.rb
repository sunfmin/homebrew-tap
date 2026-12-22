class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.63"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.63/moontractor-0.1.63-macos-arm64.tar.gz"
    sha256 "e1e758d569a9b90ee1a7226dd59e45f33b546746ea554f0954874b57924979e8"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.63/moontractor-0.1.63-linux-arm64.tar.gz"
      sha256 "232390d470f70395cf14ee140d250532e1234636cad258338a05935b1a5c54c9"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.63/moontractor-0.1.63-linux-x86_64.tar.gz"
      sha256 "605c5bd28a5dadbc2f0a57b6ef838b8fed4acd47c47d0c8b1de24cf8ec6f8824"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
