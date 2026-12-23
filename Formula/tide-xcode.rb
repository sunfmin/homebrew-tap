class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.212"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.212/tide-xcode-0.1.212-macos-arm64.tar.gz"
    sha256 "a2b3e4c0ee0ff6433fba90a19bf64132249d6d8dd521ae8386ea2ffeae731c7d"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.212/tide-xcode-0.1.212-linux-arm64.tar.gz"
      sha256 "5a278bf64fc6a7d71c6e8c7f5deec0b4bcdc8bfef88067e80fd9b8d1ef066a2d"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.212/tide-xcode-0.1.212-linux-x86_64.tar.gz"
      sha256 "eeb0b9472696d1e445a583c7c5307b1e16e0c42750f17e14da462e502bdb01d5"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
