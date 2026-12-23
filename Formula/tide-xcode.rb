class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.211"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.211/tide-xcode-0.1.211-macos-arm64.tar.gz"
    sha256 "9a5b5fbc150cf835ee9d6ab68c8692eda436181e087e79bf19dfec35cc442551"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.211/tide-xcode-0.1.211-linux-arm64.tar.gz"
      sha256 "524c4bcd673989816a5b2fa65ef754d07676cf4f031c35a35e9e4c6f3e4972d2"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.211/tide-xcode-0.1.211-linux-x86_64.tar.gz"
      sha256 "85a6b9d25c0d2963d366b8422c5281f5a994bbdc4b69dd39fd446dfbc2c0371b"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
