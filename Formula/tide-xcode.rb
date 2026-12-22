class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.204"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.204/tide-xcode-0.1.204-macos-arm64.tar.gz"
    sha256 "c1f43a6c20de1a316fda084d74c8d1bf13af1e2552d8b7e427dd0d975579ed0c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.204/tide-xcode-0.1.204-linux-arm64.tar.gz"
      sha256 "eab27559bf75c4f941552349429711d68845ec077ad1293713d75df14839acbd"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.204/tide-xcode-0.1.204-linux-x86_64.tar.gz"
      sha256 "6132d2108bfcd9e15c081391e816aceb2cd7c077df3821e555ced583a0d2bf07"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
