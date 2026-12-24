class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.227"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.227/tide-xcode-0.1.227-macos-arm64.tar.gz"
    sha256 "37468d501420a3f9c1d0c813a021f1767c064482f097dd8f4e72a92ba28e1f04"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.227/tide-xcode-0.1.227-linux-arm64.tar.gz"
      sha256 "773c716da4172d00fbdda62218b3872251b6852a6154ebf24c1b2409af44cb07"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.227/tide-xcode-0.1.227-linux-x86_64.tar.gz"
      sha256 "996277e2f31399004d92410c9143133c24d83da19db06d09b277eb43c3c9f661"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
