class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.214"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.214/tide-xcode-0.1.214-macos-arm64.tar.gz"
    sha256 "b89f3d964c46f6e95c5a0b93d0c1b5df1efa25206d214cf54c2e35eaf688d90c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.214/tide-xcode-0.1.214-linux-arm64.tar.gz"
      sha256 "3860ccaa084c80436513b7af5c7ba87672efc4dbf382dfd719b5a5eab59ae022"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.214/tide-xcode-0.1.214-linux-x86_64.tar.gz"
      sha256 "086e76795b6436be8fe228cf753fc416da4436c1376cc2dd250ba2f5a69b45db"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
