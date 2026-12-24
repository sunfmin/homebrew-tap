class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.232"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.232/tide-xcode-0.1.232-macos-arm64.tar.gz"
    sha256 "471609bacc4eb8c1121206fd8b4ef2be429e24a267982adf8c6520aa70bce216"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.232/tide-xcode-0.1.232-linux-arm64.tar.gz"
      sha256 "5e5defe524451cf49d7f0991c723806bfdd36ebe9a7d7161f145d0c377acf701"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.232/tide-xcode-0.1.232-linux-x86_64.tar.gz"
      sha256 "302baa05bd31aada705585b51432c12aa8aabde1c1f81325dcc19b09ca2e069a"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
