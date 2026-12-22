class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.191"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.191/tide-xcode-0.1.191-macos-arm64.tar.gz"
    sha256 "fbdad4dc2c4413337d85e5b93079911fa48be1dbdc94450df249294ac75dc27b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.191/tide-xcode-0.1.191-linux-arm64.tar.gz"
      sha256 "87741761bd9e30ce734d60f2bcf276319c0e40482e0a221d2a0d35898d2c9dfe"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.191/tide-xcode-0.1.191-linux-x86_64.tar.gz"
      sha256 "b13e17f360b7d2851f2ca72fdd826a1eb386ebf2adbd4d24a5ee14c06262c48b"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
