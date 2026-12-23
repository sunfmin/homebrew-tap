class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.219"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.219/tide-xcode-0.1.219-macos-arm64.tar.gz"
    sha256 "4dae34062585b27a92ec06c527f78bc5eafeab8fdb70095663cf86d8c191d16e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.219/tide-xcode-0.1.219-linux-arm64.tar.gz"
      sha256 "20b472efc77f03e27e0b6f2944c78aa820b416bd90506378b7de9e80624f19d7"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.219/tide-xcode-0.1.219-linux-x86_64.tar.gz"
      sha256 "57361fee52a2486a1752c163506dc158926c90f7dfb711b2607fe3db426a6bb3"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
