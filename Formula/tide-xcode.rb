class TideXcode < Formula
  # audience: agent
  # agent-when: Use when generating, upgrading or working on SwiftUI apps for iOS, iPadOS and macOS whose interactive screens are developed and reviewed before live services are integrated: a project that keeps your edits, Apple's design guidance offline, a checked design system, and the independent review every UI change passes.
  desc "Generates and upgrades SwiftUI apps, their screens designed and reviewed first"
  homepage "https://github.com/sunfmin/tide-xcode"
  version "0.1.213"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.213/tide-xcode-0.1.213-macos-arm64.tar.gz"
    sha256 "ac17085e6c758000dff91e9107f6d8ba9b4a260431ad8a4c53ed020970299ea9"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.213/tide-xcode-0.1.213-linux-arm64.tar.gz"
      sha256 "dc9069ee14ef5bceb7b252d6bf626224b8991492ae83eff3ec944b88398940c2"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-xcode/releases/download/v0.1.213/tide-xcode-0.1.213-linux-x86_64.tar.gz"
      sha256 "74a926341ab75bbcaacebd0d180290ae47c71dc2e7656171e1387769c64e7b74"
    end
  end

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
