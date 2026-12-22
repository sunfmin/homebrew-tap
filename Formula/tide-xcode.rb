class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.199"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.199/tide-xcode-0.1.199-macos-arm64.tar.gz"
    sha256 "c9e659829b220892caa21e92f63e8a9848941aa68c4cd63c2596f5ee79f36050"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.199/tide-xcode-0.1.199-linux-arm64.tar.gz"
      sha256 "5206151bfa99d1f284f2543af886a0e9ed1693d7006096edd35bf6ac7f490e97"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.199/tide-xcode-0.1.199-linux-x86_64.tar.gz"
      sha256 "1cd4f82b0dfcf41ff5a522db1fd3a724886f5a1ad21954acd364949fd9852015"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
