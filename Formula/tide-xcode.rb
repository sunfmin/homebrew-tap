class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.196"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.196/tide-xcode-0.1.196-macos-arm64.tar.gz"
    sha256 "0a03924b9ba7406555614f857ec9e78479a67c9f80bae0f5971463627c4a9e95"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.196/tide-xcode-0.1.196-linux-arm64.tar.gz"
      sha256 "28a89d77bd6298742f40d54e24f96f1acb10eb1551fa459bfb9e722d4be82b4a"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.196/tide-xcode-0.1.196-linux-x86_64.tar.gz"
      sha256 "83cbcaf4e10bc644902478faf6e9e6f5164782786911d0a340687373b2de63b2"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
