class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.230"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.230/tide-xcode-0.1.230-macos-arm64.tar.gz"
    sha256 "f82bd80e940cbfe7b8593c7cad0bb80885241035bd22f8df0afc7ec15f8b913b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.230/tide-xcode-0.1.230-linux-arm64.tar.gz"
      sha256 "dde31f959711f8f5c1d6bac6fb31421360e24a273929e9d39a83b4a690a2a2f8"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.230/tide-xcode-0.1.230-linux-x86_64.tar.gz"
      sha256 "cbc6546acdfbea54f6c85b286795f62f64e96149c3817b9cc57ac9744d05f81a"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
