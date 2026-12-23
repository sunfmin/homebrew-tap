class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.208"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.208/tide-xcode-0.1.208-macos-arm64.tar.gz"
    sha256 "da0d29b026b32b0fab7cd5cbe4795dae54376203be8fd21da11d9fc8995a1fc5"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.208/tide-xcode-0.1.208-linux-arm64.tar.gz"
      sha256 "af5499176db4766823dc5030c45ce0ef638395c263d9b7e95f2e73bba80c6fee"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.208/tide-xcode-0.1.208-linux-x86_64.tar.gz"
      sha256 "ac4fd29e93de6eee2cd22bb6a9e1830040de9324e07ab7ce5a299811e8e30269"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
