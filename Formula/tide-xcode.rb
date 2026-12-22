class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.200"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.200/tide-xcode-0.1.200-macos-arm64.tar.gz"
    sha256 "a18a650815f496973e98adaf886d532488ef3b31ae014d419f128d28328604ce"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.200/tide-xcode-0.1.200-linux-arm64.tar.gz"
      sha256 "c876b5baecff59f5cf7044dec0b092353b5dbb29a4ce3710997782c046cf5d93"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.200/tide-xcode-0.1.200-linux-x86_64.tar.gz"
      sha256 "9a8764a501b9031c78ae5d2447ec5d52366179feae2032266947a0130b7c7282"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
