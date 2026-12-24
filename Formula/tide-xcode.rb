class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.222"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.222/tide-xcode-0.1.222-macos-arm64.tar.gz"
    sha256 "3bf62daa5d708f500c0846a1e074eb558890c7a07ecf49091cd298ff1b716de0"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.222/tide-xcode-0.1.222-linux-arm64.tar.gz"
      sha256 "17222dead5473576c6dff92909494b40e468b528d4edcf6a9ec63e6ca290c788"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.222/tide-xcode-0.1.222-linux-x86_64.tar.gz"
      sha256 "9f4b0dfa01291beeca6123962ddfb56250051a28bfd6e9e9951bf373bd892276"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
