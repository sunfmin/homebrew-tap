class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.197"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.197/tide-xcode-0.1.197-macos-arm64.tar.gz"
    sha256 "964937f5afb911c745a55a0f2ea5de66300f909ae868b6614cd3356791d45898"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.197/tide-xcode-0.1.197-linux-arm64.tar.gz"
      sha256 "91cd6f38f1abac872bb6bf2a687c6ebef6eac501f5ae4a4cb432a303a75f10b9"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.197/tide-xcode-0.1.197-linux-x86_64.tar.gz"
      sha256 "775c8e6c9cb79a38ff834c6b8821af8a5c369c43cef37b30d423b9b8c601a035"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
